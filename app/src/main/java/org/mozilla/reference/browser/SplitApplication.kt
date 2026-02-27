/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

package org.mozilla.reference.browser

import android.app.Application
import android.content.Context
import android.util.Log

class SplitApplication : Application() {
    companion object {
        private const val LOGTAG = "SplitApplication"
    }

    var browserApplication: Any? = null
        private set

    fun isMainProcess(): Boolean {
        return !getProcessName().contains(":")
    }

    override fun onCreate() {
        Log.d(LOGTAG, "SplitApplication.onCreate()")

        super.onCreate()

        if (isMainProcess()) {
            // Pre-load JNA native library from the base APK before the split
            // class loader is used, otherwise JNA's static initializer fails
            // to find libjnidispatch.so from the split's class loader context.
            System.loadLibrary("jnidispatch")

            val splitContext = createContextForSplit("browser")
            val clazz = splitContext.classLoader.loadClass(
                "org.mozilla.reference.browser.BrowserApplication"
            )
            browserApplication = clazz.getDeclaredConstructor(Context::class.java)
                .newInstance(splitContext)
            clazz.getMethod("onCreate").invoke(browserApplication)
        }
    }

}
