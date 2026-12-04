Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380324;
	b=uVl4irrxzKthMHWzT0qzLPOgsrFTqaXCqHJGtTMAUP5AaU2ggZOTW8c8ePPo2Jst7GW5
	 SwEw00cQbq9BW0Ib3bcTE+JsneDJgxe01EgQ6gruBYc/dSRN1sMMyLb5WAAmyaJiP3E0S
	 Ky+20ECkb4aDUcc/cSDctsYpnS1n/ybmsjLNGbZ4KZl2lNXFRE7HieE9ftQ5cU5Jb7ifq
	 19NhD2sY7l2XJD7um1bhHlKaUOVE3sjS6wojsGIgdin7Tz55iWBadlQdXrTsBX3AfGszn
	 4w9TcwDKN+VCUqWRPq+lQ2Gd9Pp+Odq59IX5ZTTkGLzMcRd4Sl5/evSlvtVnGMWPyBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=of6r0IkcjzMwNEuHPokMYw0u68miCFizvpnDykxINJQ=;
	b=xKwrJW6WjO6fi6da9G39jEE0TXG9jl3R0j2oJttyAK7b11+qj4hMIUpoqKfoMcEYUNh/
	 GOKNN+/EO+0rpAPK08r5DdDjPiP9Rf0xmkKjPCAslSMkAwll+uQt8ZFjq0leuWjzvJwXV
	 mMlga8Ewjgd8k6jj3oh9otbSuomf8R4juHO45zvh0MhmfnK5gdwYJiN8WNikLXP+nt6km
	 9rvclEEZZBZiKpIYrqykfelXF6mkhNeH8EH77qqPEO+UgBDguGa8OZ0c0Afb6I6RIbTs/
	 wtN+fETgOW7rwZ5EAv/MngkhWZTZm//6QiKS2PvzklTNOpMKb3mKLrAMPW+owXnveZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=oXH8Gof7;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBA9606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBA9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=oXH8Gof7
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso918277eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380323; x=1796985123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=of6r0IkcjzMwNEuHPokMYw0u68miCFizvpnDykxINJQ=;
        b=oXH8Gof7UPoHu5WH4lFcVzjb/3r1Ovf66sfwMGZ+MLbqQHmmM98bO+90rFtbkvkhr1
         2vLuYyPmlXGN7YUe+P4a80Focw8Y7Zttq7B1kLkwyJGE9QNAPgqqN1L6aJefyXNfnEOW
         kLTpqxJiW2uYkPMNgqnSSUH3p2JXkNffLZJNOi4h94gvQH9oIpTcx67xN/jaLWU+97JY
         ZjUY2lKvc0mtwQZVjpBkODzCzxiTe3bAV0cVc+9gREQlrVQrBW95IcnzPldb3vnuSNwu
         E7GVlA1Z2erf6aMTaOwYU1I0Mr3VPwcKOUBjoHWEePowxmfP3IBhGR0AmwEJGho3Kdiq
         hBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380323; x=1796985123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=of6r0IkcjzMwNEuHPokMYw0u68miCFizvpnDykxINJQ=;
        b=dLDg0KftXGoFa8kfKF2fciyqzaHQPTDOL/RB2EyzhqqDnoFMzh9wqgyZy5kK6/vxX9
         2daFaVVcrmcqkXn0iLIoRrif4dUy42lT2t0TwxWPSEWDysgvjU7NVuk0isNc06Va0BzP
         YfFCLwc7gBeJDMfQp+vF11dLQ9NBI/J85axJmnMNOz4PYzaVhfrF5+mUif/18QCTqSkZ
         rOcrHgp4hrQWu6dc04R0h4qLUy9bK9VWaZszEUvRhbC/sSqA/SnhJO+1PqXx++Psj4vF
         V+/HkE+zE+OOkT670xqv0n1ZrRUlE6x6/n6ga4D3AGW+hUuoCg8XejIXN5N1+ulsTJDL
         0qzQ==
X-Forwarded-Encrypted: i=1; AL+hErEEOFWKtx8vcxuQGSZnr1GC3tfxaDDN8SsagxgrRGBaQiPKq/rILdP9A7+hpeU1RJv6Tli5cksKk67S@vger.kernel.org
X-Gm-Message-State: APuU4Z8SoshiDPUJRsz/aJ/Oc5SqaY/e5RFnYEdkcsDOC8vs1jXCT5Gt
	4g/qNtbn9L4CZoEX52N+OWeHapaP3nA2m++jeMcOpOIGetbalTGMkPbfSVO/q/f18w==
X-Gm-Gg: AZFdTZd9lV0unOsKqkM+YDSJkV6vaahI1abvPyfXjQWdNWnohlHXcgM71zF8uGb7RFP
	+/ffRIEQSj8DC6loXl581LGSyYgBn7+7t17W2OPk6ypMt0a19ewAXNEULN14sHFaGF9ms9byeAN
	8GxRoSH+p0eTpCV5XyA4apC7XMUz1GxMPclHyD6Tjt/yw4hAhHow79BKK4XuXaZcRc4GErCGeqi
	5PFbl0iMdheA57NuObaZ23zms2Udp8GsAHEnrY14tnpNOzhIJ+dHu5Yy57qvqIWG3bBVV7Y4OtA
	zVTIAai2QOkSbmahIaoZfMbrkkv0LJmtfalz9O+kYZD6giC8vCMN9vTb8nV32m/UwhJZR2SeqF1
	fDxcHvliQoC4HI30kYvmgULB8INN+ivwz2LV3pA/KcMtyPeAGbfHstCYzi/5CKKI2zQtDt4/osq
	1S7Ub8ce7U728rz5ztImp5PopIo1fVnHrubiSP6pTxED7y4lstcpXTV+ETowDgP6wDBPYrUVspi
	eVATcuiCuQ+IAH7omU4FD99/bJs1ZZJKcWMeCMKTTpS3Wfb91U7LmllGPpiY/v4pjsHv5dad1Xw
	XiheZ/KyJ3346RJB/DOTYvGXizvcLw6lQmV0UC9S5nsriPuCH1vGBwveXYbeOQ==
X-Received: by 2002:a05:7301:4185:b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-3875212bab3mr2322878eec.7.1796380323051;
        Fri, 04 Dec 2026 02:32:03 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:32:02 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:50 +0530
Subject: [PATCH v6 5/9] rust: crc_ccitt: add CRC-CCITT abstraction
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-5-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3228; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=dDM0WDwmPiJ9OeKO9/dUsSPs3MAiLWHW+9mzAe2Yw/M=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZiFTQVAKx8ibKxCjwH1Ik9gLpy4wXZrPM6n
 v2ucdUJrlmJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYgAKCRAFzvXHieVa
 dCRZEADRpU2qEAXI/43Lc3lwfE8LnyxIcrbRTEIvGRbjH2vv1LWTSFlffxv+1sJ2PA7omwawI3/
 Uhp198fv/t/c65qjMP96gREY8NZfqSba3zCg8m0p5f6JAYimNnfoY1DdqlRJTSpEtCFR1rQ8CSI
 22Q9qvMJLvWcet9mlLDcemODR+Y7t7jvBxTGrIH+CnXXIst0HZYS+L5aR1Wx7leIIBYYRV7r2bj
 0b5F9s/b/HRn63AzzB+yiALArE4mJ73IjPfDAIuUWXevI7D6h2YbGK8XpDIZFK9m0bTZpWl3SOs
 siFgl6HhAKzOEx3eIZMdX6eDZzXdRF7dSAQq9CZ23yMk964Ssi2Dlzt0CsVuVCM7422S5Y2t4WA
 d8a1RG175uylWbJO92/gFzX4OzGeE0W2Rof1ulSYzmf3leES8lIG+cT8KbLj5eWERfT1weKvRf6
 H6GQIOUD5NR7S8y2iGnQPs4tq6ZiijHEqqz+WbFA4LueSWVTEaPY+ayP9mYVTEsVKPi3CtP14qD
 153zrRqwZMIXLVfGMzeJV1qRVhWRUQzYmdB3m04iwHba/ByxHl1cBJYO0R0thrJ4clufN7315uZ
 bA+5HOsRjs+WTo9dNlQ1U9aTKB3WrcXQ+ONLaKkm0OYB+kMXjkgGEQHFJvHhEi15JZqai7VlDXH
 DoAAOTCb6aVodHQ==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

The module is gated behind the new RUST_CRC_CCITT_ABSTRACTIONS Kconfig
symbol, which selects CRC_CCITT, so the C library is only built when a
Rust user actually needs it.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 MAINTAINERS                     |  1 +
 lib/crc/Kconfig                 |  7 +++++++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/crc_ccitt.rs        | 26 ++++++++++++++++++++++++++
 rust/kernel/lib.rs              |  2 ++
 5 files changed, 37 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c997..f6d0a4fecc41 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7210,6 +7210,7 @@ T:	git https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git crc-ne
 F:	Documentation/staging/crc*
 F:	include/linux/crc*
 F:	lib/crc/
+F:	rust/kernel/crc*
 F:	scripts/gen-crc-consts.py
 
 CREATIVE SB0540
diff --git a/lib/crc/Kconfig b/lib/crc/Kconfig
index 927fc6a6b2b9..628da2d30fc8 100644
--- a/lib/crc/Kconfig
+++ b/lib/crc/Kconfig
@@ -32,6 +32,13 @@ config CRC_CCITT
 	  The CRC-CCITT library functions.  Select this if your module uses any
 	  of the functions from <linux/crc-ccitt.h>.
 
+config RUST_CRC_CCITT_ABSTRACTIONS
+	bool
+	depends on RUST
+	select CRC_CCITT
+	help
+	  This enables the Rust abstraction for the CRC-CCITT API.
+
 config CRC_ITU_T
 	tristate
 	help
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index cc41dc946757..f2206f6e1833 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -49,6 +49,7 @@
 #include <linux/cpu.h>
 #include <linux/cpufreq.h>
 #include <linux/cpumask.h>
+#include <linux/crc-ccitt.h>
 #include <linux/cred.h>
 #include <linux/debugfs.h>
 #include <linux/device/faux.h>
diff --git a/rust/kernel/crc_ccitt.rs b/rust/kernel/crc_ccitt.rs
new file mode 100644
index 000000000000..6042ada16967
--- /dev/null
+++ b/rust/kernel/crc_ccitt.rs
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! CRC-CCITT computation.
+//!
+//! C header: [`include/linux/crc-ccitt.h`](srctree/include/linux/crc-ccitt.h)
+
+/// Computes the CRC-CCITT of `data`, starting from the seed value `crc`.
+///
+/// Pass the result back in as `crc` to compute the checksum of a buffer
+/// incrementally.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::crc_ccitt::crc_ccitt;
+///
+/// let one_shot = crc_ccitt(0xffff, b"hello world");
+/// let split = crc_ccitt(crc_ccitt(0xffff, b"hello "), b"world");
+/// assert_eq!(one_shot, split);
+/// ```
+#[inline]
+pub fn crc_ccitt(crc: u16, data: &[u8]) -> u16 {
+    // SAFETY: `data.as_ptr()` is valid for reads of `data.len()` bytes for the
+    // duration of the call, since it is derived from a live shared slice.
+    unsafe { bindings::crc_ccitt(crc, data.as_ptr(), data.len()) }
+}
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index db238655c700..5aa46a1982df 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -64,6 +64,8 @@
 #[cfg(CONFIG_CPU_FREQ)]
 pub mod cpufreq;
 pub mod cpumask;
+#[cfg(CONFIG_RUST_CRC_CCITT_ABSTRACTIONS)]
+pub mod crc_ccitt;
 pub mod cred;
 pub mod debugfs;
 pub mod device;

-- 
2.56.1

