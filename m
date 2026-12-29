Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537743;
	b=el4wdu8iBBnAC5b2ykSdojSCtMDRCQR0C5koJE2LTX21jl+bXmx32CLz/LU5QvmKcVXb
	 dN7IbryYFL2W8F89eL1rMDFrt50xqTZr2UkWOHJfqCD6YbM+0oLNXrgoYkRyq31co4z1J
	 X2mPOnehGpsCvLwDl5/OkVxoU3aKsfQqsYeYJO9jSx1eB0n29OaIjIUiQ6icEBVzy0mLr
	 oXwbwCIyiCkw55K5jcRILiZh8n6h5ILJHQweZqaAUgCKC4vVxnlSUET483AW1FyyH812k
	 A82MmTV0TYhKtITjvOg94XyvRvUGDy6rw4DT4105/AjG6YWyMkUuYjKs2xURJG6CAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5lsYGnVOq14vgkrhAD9HDbLR92lxbpqiZffRLB7fHnc=;
	b=OZA3N0edBRjMsw1hXLgq1cQFjPtFA8ed+Qav1aRIUKk/N2+d4jiueMS+uT+ai6xJn4ym
	 Rcr08wmFpN3C1HdUC9zef7Q2HSSS8S/WsYVwVACQLw7/03ZNjWzTQ+PpTCOeW+eyOFpgC
	 CUB1fVuwqjzoajMFW1h0zp02b+l/fIfi77+pLRj7omfp0pA0DCJLA6s+pBHldMzbZ+F44
	 dTfJD8bSS81xjdicXVg9XG/+Vju0BGT6IjbF6C2pbhACUAz7BCQK8VmV4URZRxiYcmWqG
	 +0ZUsGmhKP7diYOWnd098v7J4pAF7Q6/nfKQF0OddChHPkRaZhNiQnOAaGYHWKjrMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/cMGJ58";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596A0606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/cMGJ58
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so7253255c88.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537742; x=1799142542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5lsYGnVOq14vgkrhAD9HDbLR92lxbpqiZffRLB7fHnc=;
        b=k/cMGJ58TKm4xjIKCAvWX5V1UDg01iZpnxxqHjXYo9dnGmCTOdrf78VstORRfwi/6W
         PkJuDwSKiEaVazrer7c2C5rJvN1moSrVsOKiT7GUeie0xfKu2b2bvPRhcQc01QBLIBRj
         uel+2G6Hc3frW86sNb5AUTwI0Nn4rOxHKO8k87dFGPhAnEQtpAjezqyjTqwloaOtUEa3
         QJG/GzuQmrIE1f0L4TsHiGp8wNPB3OjlQUG9W3yW5bfmLnKFd24Ibr9cUkMAm9UEk2hy
         fQiqjgGayPdVfqcS5RluD1hu5v9odTVsKv6ukqiNaYAg0BQzWAzHFnFRhYhhROGB6MS8
         a0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537742; x=1799142542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lsYGnVOq14vgkrhAD9HDbLR92lxbpqiZffRLB7fHnc=;
        b=DWXM8TZfUWBAvlMmJVZ3TnWCzL3ZSddTe9ru3VICdOPtr4ab/ZDW3rPrBICvmid2ML
         ABkMdsYtXYARJRvlG5BgPzU7GJt6onA16lXs8qUPgj7U8aqazdmtza39WtHLwhD07bI3
         n9Q0aBfip4riXEHBU8FKRR+hhDWeTysojh++W1BA75sZrE4oUwORxdy4T7o59mxwZjiO
         l9CUsmTiSH40CXT1jA2b9A3DDHWQRcxf2fPMH9WGG/PzdQJFaCWwFmfZyZJOFGFSlePT
         fijnxyATbVB0u7TJXDD1PWQCV+1fREe8RhUh0vP3l1iF1Ciu3UgQ8mfRrrJgKLSd+qJ9
         ogTw==
X-Forwarded-Encrypted: i=1; AL+hErEBt5pULYEqhaDOHYnPyEZvw9XcrAy1r3VclEEt5MCKGhMwO3/WZDSM4iJlIa3aV7TH1AM+y+8U2gQH@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ogQfg32A/TJW+10PXd4Gy9gi5gVSCXpiZCWYzEBkbWI1hWs7
	d8ap58IdfE6oNVj9Dn1wz2skYbUJgUoeHDBGz5wOuNmdGMga94XceKuX
X-Gm-Gg: AZFdTZcsmqOWedNf9p6NstydNv0KmVeyMbB8Rl47tveHBVh0HvX5MBVbVD+ZmRPrMIJ
	M66GsbcV8RjWiLslnbIlOwU1sKDRy3u0iRskTIC2J8khKfU5JKQ5gNCBJR+YYdEAWhDCLqbngrI
	IFBEuC7Q00MydEPY45sn2e46HGM41/Vlwd5be5MY/5PqQYPaC5kmRb3t6hvrRNqajn/EETxdfPx
	B3xwy/ol5XxdZqP6Rbw/6JvQkhV6PI5ZqcAyPgvYcTl88FOjjmxWOteQvdDxz2f1TRCowV8+XAB
	IlrVjprVEdyzqWTebGyvSeAy3XXaLuFhWfsA+HqaXkK5rK+0TcS/BGJ7gBWecm/cRQX4Xio4Uu6
	hiA0gO/CbQ8pvaHTk0OGJDR43S/1yUbYo3yIufFpSgaLQsLdia/0nk7crS4edRZdm2TGXj+hmlV
	rsEfNFMl15Ok1lstOsAhEjbfayQj5zLGUc5UpUEKYMv0QkLMti9rLq0oSY0yp+/qPlcVZx3t6Eb
	WW2/pgc6juzXSA5QRfczUqk9VlulPH78O0CMmq87Fq/zyv2i3bMs0lYesQW58hH283wQ1ICyh0s
	nQs1fPDNCT2RGsi85wdsfjcxgXDM3Qkss0cOYtltYwje55spcA934bYw3n6rzmC6en0TrT9KBxC
	IDf/KzWmBTSA5/ZSwqEFi8Q==
X-Received: by 2002:a05:701a:cc9a:20b0:143:5cb4:30 with SMTP id a92af1059eb24-1c9b26d2be6mr22177552c88.3.1798537742411;
        Tue, 29 Dec 2026 01:49:02 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:49:02 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 3/3] Documentation: ABI: Document SGP41 IIO attributes
Date: Tue, 29 Dec 2026 15:17:56 +0530
Message-ID: <20261229094756.105166-4-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229094756.105166-1-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the SGP41 IIO attributes for raw VOC and NOx measurements
and temperature and relative humidity compensation.

Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
---
 .../ABI/testing/sysfs-bus-iio-chemical-sgp41  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41

diff --git a/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41 b/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
new file mode 100644
index 000000000000..9e3623cfc747
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
@@ -0,0 +1,37 @@
+What:           /sys/bus/iio/devices/iio:deviceX/in_resistance_voc_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Raw VOC signal (SRAW_VOC) returned by the sensor.
+                The value is expressed in ticks.
+
+What:           /sys/bus/iio/devices/iio:deviceX/in_resistance_nox_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Raw NOx signal (SRAW_NOX) returned by the sensor.
+                The value is expressed in ticks.
+
+What:           /sys/bus/iio/devices/iio:deviceX/out_temp_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Set the temperature used for temperature and humidity
+                compensation during sensor measurements.
+                The value is expressed in millidegrees Celsius.
+                Accepted range: -45000 to 130000.
+                Default value: 25000 (25 degrees Celsius).
+
+What:           /sys/bus/iio/devices/iio:deviceX/out_humidityrelative_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Set the relative humidity used for temperature and
+                humidity compensation during sensor measurements.
+                The value is expressed in millipercent.
+                Accepted range: 0 to 100000.
+                Default value: 50000 (50 percent relative humidity).
-- 
2.53.0

