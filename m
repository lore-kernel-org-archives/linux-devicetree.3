Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380292;
	b=XZFqVVVNCGkdrbqGj/2Lne8ItKt5OOEULwFTKNqhjcSF8b/yWM3zFpmDvXv/YOpV0Qr0
	 tartj8rZIV8LWmi8rxnYa+X6mkw36sj8ahG28JIzK5JogaBM4A6Gw7fqDvp4y3RlszcJf
	 YW7xbZX/cMTJGQgcKfA573sE9I7orlKy3yTQQLZz37mIU5ea/u2uHCLIe7se8WUdM7uGT
	 UO0jUTqTyNhA3WC3AeDYO/DNfjzbUkNfnNqrm9FzBnNbztUsP4vU65B+ESUYQR2eLND1D
	 tAebJjtlnOjX7Zxs3ZE6U05LiU5MSQTyq/NgIZEZNNe8TYNqKjwVYs81vn5qaeMsgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vYiwCwRzKlJWu+G/WliIKrQbSsZvtnxNf1vVy2+WXos=;
	b=dZz3WCfMV5/pG877SavgSfr+2hLK4HhIB8UEDNds3JJvHH4cI+epnJo6MAwfmG1Cv39S
	 IzRdpiRFRmTLGVnzZ38IYcYt0cgjc4/L+g5lWT3rCA1GDSgCxvEkk69SSz9eTeQtD9tes
	 yjvyILZ1+cVDz1ssP/BmAvuIuxcKEllnqeXl8twUZ5Nr5DSOwcNqsGHiavBIQHaTlGx9U
	 xsZ+G0Ac+1HY1pnjgwm6+nZ+OFe3yYgSgihP4CCAUuOVNpnovtbYI17r6868Qc25C57L+
	 R3GncRVVPZSvhDacxpYCAap9mkWbceJkKVQPhL+xrUdHjOzEY4GVEylZ2st7lF28BBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=supxqnMI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1640F606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1640F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=supxqnMI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so1260552eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380291; x=1796985091; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYiwCwRzKlJWu+G/WliIKrQbSsZvtnxNf1vVy2+WXos=;
        b=supxqnMIqyroUFFBP31PG4lQSx/rKzegj62XX226EnLbQsnjondgmqyKz4rSSoWQtd
         atsXaX5I+nPKhQasKf3Vt/xfng8DqeBMreHsLMQfGq7zQpRIEthOYQOP5BQz6W6z4Wl2
         bRe2ykvtcHqs7VSwMcTDeWK/gkE7bljRNoICMp9keT7Ry/YKxYP5nHQnBd8mG4Q9sXon
         imo8SfL1gcNdKOIKB9DwAVP4iViLr2oORdr0kp+q/8nHtL0sm2ve9JhUfFFjamucJH4k
         ubtgAjN+IlHo8MKq0b6bQC6yUt0OjxMCwUQiI5I/SNFh/LgfMm/u4H6TKd4oQBdThPtZ
         P4lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380291; x=1796985091;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYiwCwRzKlJWu+G/WliIKrQbSsZvtnxNf1vVy2+WXos=;
        b=M1UhAdrFYW+SzAvL7ARcrUuB3Nt2lUGv1Lz87dDeHIS9SuXT/9PtF7d2Wu645ZIK9d
         26iH3/gFc+/BQyR83qOD2GWFCcYCpIey1DWhxPyb2nGwWVSpVdDpOJrXKTK6WW7+oxlW
         4vvIaMYFojYJkh3UZbev2/rsiFOm3n4TzugCPCrSGglI3DE+XnmAKK4krbI+3qfqb5TB
         tewQvKOiCJaGJXr8pmWZ0sejmHwzxb8CHluz+WfZ45U9VNgbVfPu/eZRDsISiwVu83Xe
         3x4fRhmvBGAvPSAUh7Y53rPD17/RfngqD0FAWdbXVdF7NBz9OfrtUR06iy2qfp48AIaA
         46VQ==
X-Forwarded-Encrypted: i=1; AL+hErHO5RY9xMWCyRHqjVH4e5mpWMSjFyDiSYM3yBPg+102FtFH+/1f/DtWFjrJDKQWY88Roxfoiv+v33gr@vger.kernel.org
X-Gm-Message-State: APuU4Z8/61Dn6LrvXzgyABfuX2cS6vbbTWeM4cIip385mr4nR74cDE2r
	terc90hFaq9Z5pZk12wygVdFqThy9QxtfoxejHtckFue+AB9wKsHdHEBhFPxr0xn2Q==
X-Gm-Gg: AZFdTZeKYmeKER3XASZ7HuAdbv+lIy3KU+8t04MwV77hLgG+BcJJvj+Ky8ANu2+ol4t
	xa+9gW8RwxEFkKTtrjZ9qc55nSv/W4APRq5Xf2xIWk4Zo+Jfp6AhkfgSZDuPUxnwskDl8yS8Q5E
	9b8uvNHN7UtLUQ+K+B5pidt1LBpHKHZriq28s6wuec0nntfF6bP8g/v6XshrZtvvW2FNwmxnglL
	nee1aG6+C01vDfBWNEwgkzHtf/Z0HR1UoDXgBzCaWe7bJjBR8Ta2kRpmk9QRVM80gIk2GIQhgQ9
	EvfFd34gMmmv2DX4qIB3+XoPfWJmBhwQL5gGYYu5mcxguMH0w+i4d6gC5fqdmlbul1IFR0UgV4T
	BVqylQA4bmSGgZ6WuXrbw4Aha9axlIJKkOFAeikrM3yCfynHkFs4+jqIgoCIW6NNAljG36L8Hhz
	DRXNwx5eYL7jr/cz8S/AuE9BRX989BTMXmkfGoPOLTCtcsECiR6L5C2tBy74NdbJ8CskMpvBPRa
	ukLpXcUvUjqel4qDDilR8PzVCg/8tsRrtx2TE6znRmJPYc0gkvlI/DK98lySQFJ9cOMz7q89D25
	eghK0p2HKLPGwviVtiA8rPTBIuFZmDeVA2iKCYH7
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr1741144eec.25.1796380291028;
        Fri, 04 Dec 2026 02:31:31 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:30 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:47 +0530
Subject: [PATCH v6 2/9] greybus: operation: arm request timeout before
 sending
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
Message-Id: <20261204-gb-uart-transport-v6-2-668b333ae71d@beagleboard.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1465; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=m76EZRWmzOiHgo7n9ySwzlTuqYrthy65kfTfv8A0jyQ=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZh4nW2uZ6XbVERapTY4fjScltJKz1AdTvBm
 3pz1becKaiJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dPE7D/9JHVwqUwiQIz0N5uKbgW19Q1B6lSirinMzRc5/75NZjwzmB9T2L3xlGLjnULaesyqhSqN
 mVFC7NR21F5MPnEAmkmJAdATD5ndklm40bOARj58Q3kCoo7t3gcskUnPn+LEPWxzeiokxuuBcYz
 jEW5xhD2ojEXlUNy15fb4VHPCj8vwiKTxJAK+q6YkLXHwXsEyMbn3KMhx+DTbChCEknUAQ5tlBi
 pwn9XQJlspc0X14vuI4TgfKzEB3U0bIDZxItonQ2itNqn6ysbe07ket7wxPownu8GwAeaDLnzlW
 5kwI5qSROYjcIa1u72xEdymLgeKs7IZDq3V5dArLo7U+XI1GWMUud22V3zBre4vjk62sBZ+f9+v
 kMecJ1a0ErRsyii+jYcvCsSbfrJg5tkGKdYxtme8B7ZqxJbukVDMzlF+sNy2ttn5CUbmpdphOqJ
 wloWF0IOcWQkblOd3bSSqxmvk523DXLwftdQW9XTE01WyjyoWh6xCMvMQ+n0ONuPjWXBAf9kS/E
 +JdOfgbraAfj9zPqlN9CJ0RsLro08DRDnfLwKFij/hSB0PFTc0l+iGaf9a2f/evPHwOa2/1nyYm
 H4+seb2QtYUgOfaaAjzE7Eb/f5baaxw8rDQ/wT0fCmtcIh9oH8QE5pCEgtY4RgCAJt4Xn0x65+Z
 BLQDR/mLomW2OzA==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

The host driver can complete a request before add_timer is called. The
main case for this is softsvc, although, depending on which transport
is used, there is a possibility that response arrives much faster than
expected.

By populating timer earilier, we prevent the starting a timer on
already completed request (which would then leak an active timer on cleanup).

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/operation.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/greybus/operation.c b/drivers/greybus/operation.c
index a9eada39ec79..cac3b0abf62b 100644
--- a/drivers/greybus/operation.c
+++ b/drivers/greybus/operation.c
@@ -786,18 +786,23 @@ int gb_operation_request_send(struct gb_operation *operation,
 	if (ret)
 		goto err_put;
 
-	ret = gb_message_send(operation->request, gfp);
-	if (ret)
-		goto err_put_active;
-
+	/*
+	 * Arm the timeout before sending: the response can arrive, and the
+	 * operation complete, before the host driver returns.
+	 */
 	if (timeout) {
 		operation->timer.expires = jiffies + msecs_to_jiffies(timeout);
 		add_timer(&operation->timer);
 	}
 
+	ret = gb_message_send(operation->request, gfp);
+	if (ret)
+		goto err_put_active;
+
 	return 0;
 
 err_put_active:
+	timer_delete_sync(&operation->timer);
 	gb_operation_put_active(operation);
 	gb_operation_put_active(operation);
 err_put:

-- 
2.56.1

