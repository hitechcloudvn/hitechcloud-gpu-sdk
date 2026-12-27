// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-gpu-kotlin:0.2.0.
package vn.hitechcloud.kotlin.gpu.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.gpu.ApiException
import vn.hitechcloud.kotlin.gpu.Gpu

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Gpu()
        try {
            val result = client.services.service()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
