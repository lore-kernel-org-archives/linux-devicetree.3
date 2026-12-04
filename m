Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380303;
	b=LQWAUBl4gBo+FgpC/LdNWnI8uXCNUDF18jZqUPsTyDnVLTOWRv1q/jNq3sm7tkVbbrMR
	 FK7wUW1JzGYeIIXZ2RkmATzZoq782FxcFCHLJYoZWk+KXMav8Wzn4uu9xGmy6/Gt6RN08
	 ekms07UO/9/ajK14dXlCaXxcE17Qx/CZTsxsvkJujiPfC8LPwuyvzksud5c+7W1QEHWio
	 kTlJVSq49iKgVYEuVCvCI/UVhCKtwRspPcXYeT15pGwNvvsH1YFEHPypL1vuC8V9TsiS0
	 Vd2Mi/5ZqUXjSSx4w839PpBK2IT1f+BvQeIbMEwoy1JJhes/Xv5Yxl9Gfxl0N+Y9Q8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SuqnoHLC60tE7ycqX4KxwOkXviQCHrcpCz7RIc2p7A8=;
	b=dhwFdqTG7GJ5F4EnsEO085G0orad7uhtCKIVXy8ngq74Oui+yPguIzBS5cgye47KBNOp
	 hEmOQHeSKz+E+ozTpGzzrHiMuZlHP+tRcEa4WTM8J2KomXHZY0rvjMOp/Xa6TN6jrgEv9
	 KeXtWGX+4aQ0U1lbX7sbgv0Y3d4YVjy45XOmsfmX0iOpee1Kw8/3UU8Yd3TcPBH3k82yw
	 xyVZinfSuIHAE8dZ5UhTj5ciYYntXuS0N1UvxGYKFHyULw2JY8zozIRGdv55kZg0WrEEw
	 RXvZ84rGagWiUSTh2FqxNGPyCtxGsWI/2fRx8sbHHa9C7Q1Y1wzwC5yAmn5AyfHQuKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=Lq12HoZs;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E302606A337
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E302606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=Lq12HoZs
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso906453c88.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380302; x=1796985102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuqnoHLC60tE7ycqX4KxwOkXviQCHrcpCz7RIc2p7A8=;
        b=Lq12HoZsQUgVikpV9RyUhU3egXpUHYpNRLNPObkCMaNzLiK4Zbu9QhEYcQt1egXOJC
         cgBnvoCSDz26yrs+3LMvfKaGV8FGJpNLfKsqzkplF7RD9lNaqHTc7HalCvNiTp8CJJaq
         huPPETzABfjlVrYBxa1s8a0WGgTjY2WOj1QBriUMzy8iGZJf2dwVzMZ5rFBnhOklJ306
         OXY6FKjIq4WC6PwVlC3+jOe0WwtFZHvkPRSCS3xv211McERn1sEm1FoQgrh1Op5Sk9Od
         63jAGRVbSObpMzd0njulzzzpj8UIyXdLoSRKmePZFAwWaogRqCX9p/fMEf7dtiHR5zEq
         yZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380302; x=1796985102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SuqnoHLC60tE7ycqX4KxwOkXviQCHrcpCz7RIc2p7A8=;
        b=bp2NlLcOkRX0MTKMOBoe/gG3JG7zByk+jItotIzbVbPEGuuHpVdHfhtg3Eo1PJxYcu
         4xzwnz3FyQ6c8bJ1PnM0Kdc7yd46NtlL/K+YLekbynI8T0TLeZUL0UoMIeaBoWfWoGJB
         twg5GWFiqs88xlntCLTcBTQI8c9a7bWniQVye6gofPgXccRGTpUdLrDXJH9/Pz7h8WhH
         /aXgJWzsQmd1BFxJRwgYLSipLNS6DwgEV7WQWZzwW3I860b+bg9jYwNhkuJMBFN6MzVI
         tKwpMI+7t5erWWRGQKLvKXxwTprjDDh+6OAFHIgGxjdISdJq0JGatynr/0ZM0aMmjMTK
         wriw==
X-Forwarded-Encrypted: i=1; AL+hErFtdW7P15S6uGT/idfWvlD6GsFGkomvB7paoxPngEwcaBuEts68OsYiG9OqFbjflBmqLTp3WL/gtQRz@vger.kernel.org
X-Gm-Message-State: APuU4Z+dXgfQvRBd82xkkhGO0n7gu+ebYwQBYTJ9k78N4wQ+IgaKyDN7
	M4Ip2HI8DDKPJtlVm8LL/VEjQS33w5YMafcVNPdymvMJGLaI9/C5JkXGUz1B6udSvg==
X-Gm-Gg: AZFdTZeE8+CpSqJt9npNz8jM8kMxR7UaY/EMj+3eQ7qMMk1rUUqMBLIXXGll1MZcHs/
	UBezmWmi6aq5boEkKI0SRH93eASLHDWb0NisAwd2AuUrcMb5uBKD1q8YHmb69DPzTQnWQEcPPq3
	FDDpAB4CTSYCJBVh+dVQz3gz6z/eLswT62Xt2w3MvpX+g5XnZ0ELa2xo9jVQaaJ1BZfcZ4gTbM1
	8aoPo9YjUtsB3MfZfbe6UU3vwI8+b36h3nIxtp87dfpjMHAK4CpMu8VjMce2CwlCoiYXRxzjQX/
	XnFym+MToMzUMGflR/X00PO9H17rNF+Ib4ClxIFeZ9LwtUUTm1QU5J40HHq3H00+YMa1p5YumaO
	J7ZeW1EsBvjze6aqXhDiuADrMA61E1sl/cOgz7EKwyxFwK47ECKf1WNGp1U+GYB/MqN+TvO2D1m
	+xOb5zbWiyzZ1yAn9vB2U2ZC7zAzztavj/mLNz7mA2bR7yP7CKTOSPmbU5oE1DwRryzUUsGu49r
	yMiMqQwXeMaV0+S5khWeoqU8ySZi0dZmWvcSWqxDFa+kTrC0LTnf684ZgXuy1hxYG+HdU/xntKI
	QesUU8ogpVKBls8XryuJeyKUfYqsw8OFqKvOSWnACw==
X-Received: by 2002:a05:693c:8116:b0:386:319b:fb0f with SMTP id 5a478bee46e88-3875220ddf9mr1951320eec.38.1796380301673;
        Fri, 04 Dec 2026 02:31:41 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:41 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:48 +0530
Subject: [PATCH v6 3/9] greybus: svc: add gb_svc_flush()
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
Message-Id: <20261204-gb-uart-transport-v6-3-668b333ae71d@beagleboard.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=21SALhStB9hN3SxI6nEzKxLELTVKBBrP66H0iLB6otk=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZh5mnoFQCs5GpKD8biIChLGMM+OOP873qwe
 VRvDuD+6qWJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dGoOEADA/kKoWAGqTcRZE/MEYDJTfzM/cQqmwduuDX3+70RPT5BJ6/HeF57PhX0H7dfWMUtKk6b
 dJaaV/SXoGvRsnccYdxTKkZHteq3mfeKvuPuR18fImzOyzpb4zTS9sdb5cb4FXCpdL1WNjO9a9w
 HsSJZlDXzNWhTEQki3TTxnm/jwFIzofCdBezygr60UkNA1gx3q/Ip3u9j76gIceZ6gUgNqfYXBx
 J5jOrOYzLlda9k+u/0HrleEAUvxyI8xn+d/AuxgPob0l4wsPMwpSzQsDXjJy6yhxxR2VtXlihmD
 CGgFQB/2op9PJv3JmMcyCfLWobdvmPScbOpARcuZelGBC9qa/V7kOPwQlZHumSL/Zfpmk9vksgi
 FOrw3soBHAk2Z96mHze7LGeqff9jG7amM/uwb94mmL9aOgfAbMZDN20HVEUGhsOnQLWATLxtiwa
 1X8565z8E904AY3N9VmIJOuC10weaakwQz0eFyFphc60ULqYFAVH90FrWUSZpiJ3YDeKu8jC7V3
 2k4rZNEMLKVNSyzY/2/AKnSmexnMKsiOoz/kTJFlchbxgGX4ZvvNmvTcR4P1GJlnuBiJBLiMwNa
 FOuTj/Vfto7MaxIsJ5jMmCgYCp1XwVML8DP9lM8dIpSN9DcF8UyIXzAQoIL+++Iy14huXCA7OuA
 8Mw/ucyvFiNtKbg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

A host driver that is its own SVC, such as a software SVC, injects
requests like MODULE_REMOVED through greybus_data_rcvd(). The core acts
on them asynchronously: the request handler runs on the connection
workqueue and queues the actual work on svc->wq. The response is sent
before that work runs, so it cannot tell the driver that the module is
gone.

Add gb_svc_flush() to wait until every request received so far has been
fully processed. It flushes the connection workqueue, then svc->wq.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/svc.c       | 14 ++++++++++++++
 include/linux/greybus/svc.h |  1 +
 2 files changed, 15 insertions(+)

diff --git a/drivers/greybus/svc.c b/drivers/greybus/svc.c
index 490577731a19..788d95b4b87b 100644
--- a/drivers/greybus/svc.c
+++ b/drivers/greybus/svc.c
@@ -1381,6 +1381,20 @@ static void gb_svc_remove_modules(struct gb_svc *svc)
 	}
 }
 
+/**
+ * gb_svc_flush - wait for received SVC requests to be processed
+ * @svc: the SVC
+ *
+ * Requests pass through the connection workqueue on their way to svc->wq, so
+ * both have to be flushed, in this order.
+ */
+void gb_svc_flush(struct gb_svc *svc)
+{
+	flush_workqueue(svc->connection->wq);
+	flush_workqueue(svc->wq);
+}
+EXPORT_SYMBOL_GPL(gb_svc_flush);
+
 void gb_svc_del(struct gb_svc *svc)
 {
 	gb_connection_disable_rx(svc->connection);
diff --git a/include/linux/greybus/svc.h b/include/linux/greybus/svc.h
index da547fb9071b..ced5fc3a9c6b 100644
--- a/include/linux/greybus/svc.h
+++ b/include/linux/greybus/svc.h
@@ -63,6 +63,7 @@ struct gb_svc *gb_svc_create(struct gb_host_device *hd);
 int gb_svc_add(struct gb_svc *svc);
 void gb_svc_del(struct gb_svc *svc);
 void gb_svc_put(struct gb_svc *svc);
+void gb_svc_flush(struct gb_svc *svc);
 
 int gb_svc_pwrmon_intf_sample_get(struct gb_svc *svc, u8 intf_id,
 				  u8 measurement_type, u32 *value);

-- 
2.56.1

