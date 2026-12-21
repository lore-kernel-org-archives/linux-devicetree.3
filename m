Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871416;
	b=lkCWYAPQkwpKPHfSYjTEhBMFCiSwZa1XaAZff9ED+zf66SceG0R9DG8UqHxALYmh3dcH
	 +07EEcWR/Z3cr/VrjekMMaIfdqqZyZjMfKRkDFJ5RCuCBi+j9vWbcu9o+I5RbN4VLF/jc
	 a4trHNIng2kZFnpb1zQFVpyC6Iulw2DTqN4AeWLOdGAlP+Q5r3oassdscR56HDk1jWH4D
	 0sUAVvQeHUcuz4gv5efoUvk/PKiQfJK8ZpE7SN9tBXsWnSb1OH2x4MyPEjt3Cyvf6G2A2
	 zq89ymKF0uSiLfMBtlbX3P2gtuskxSAtDSp3K8PD2fTMcAb/s9eAwsyf6mQf9Spx9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871416;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=;
	b=LColLfHJIRyUyy41WZIaBx6a3ZjmjWzVt+qMjepn3QnkdfQbMvc02S2tVMQUISTZtItv
	 PSn2zJtMrdVjgk50qaIz0bb5p98ToM1L2Vo/AhzOLfz1wfT4lBEGJNUK2clt9EYRvNwdm
	 fNGsJ99uMUMWW21gbP8O7/JIraC2y10v09XTJiLoaUsrqdZSORHR6tUm0VxL8YBeua9IX
	 BLENGjMiU8SusiysdbPJTSdBnhEU+3i1aXMgD5QoEkllCHbbun1iGyGc2tkZvnl8tNRS2
	 SNkxaXcwSLZEo2bhZfpVLCqrudPBFS52SQc+HvEZcivJyk75rrlQDngT+mX9sfxAyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE543606A330
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE543606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so10572005e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:43:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871414; x=1798476214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=;
        b=H7wopbzDyqQ1ApWTX5rwbLc3KoDsGXmobIx2szd4fIhHueFP4zCFX8MdDdLCdZONxK
         yvS7vql6Rx/TsubHYppZmdytyaddcIGNInPpYH9yuLFq37kUVNClHYk6gURuUjyeAZLJ
         PFXC0tUPLE+XJEi5xWQRdZPByV0yquRTjNvlb3GSrWj9e8U9IxXcvpa3SlX6lJsm+rfw
         0uoY0Aj9ksc4xQ6dFrOGKKC6mG77FeUxE5EW8ZIEPJIfhKG1y2ktr/pxhSnFqwkPNM4u
         YfP9Nq0wK1mpWWiWIfEBQF7MuKbJbkx24Swb3OMktx6uuBxsJL8bYdo+Pto/BdfrHtWU
         w0lQ==
X-Forwarded-Encrypted: i=1; AL+hErHc9Lc7OxErZ492jgJcvwVgkbA3HdF7eWkjK7TK7Z5R+Yik8FEMWi3jYYIx70vBl0dVnqoj+ttR99wB@vger.kernel.org
X-Gm-Message-State: AB4q+uFjX2ZkBFqDuRqzgeIPRVcqT+ifamtZm28uUy0U8Fj4w0Wu8jSq
	XdsMYNsFVyqSJ7iGCe275MXCi9Q5gVE5CKaTNUWdb17pSWul7jhsZgUk
X-Gm-Gg: AZFdTZd333Rol+vNxAnBCAklmLvOTBFpBuxCDSDaTN2mOrV8JGJyZDAwHoERfb3qFVZ
	62SdT5TmEgbwrGGCKk3EFwitY9j7qg2f9jfpEJx1qcmCkowCn4kBEBsb86OIYCnS5ZSrAlAMyXr
	NTjld6pep11x0lb5JuUl0Gh4SdBxXwh+JBVY8ogCQ7cpdmgTcX90R3ldKFBforLWQ47ELrc+Gv6
	hOtSFagW/Den2IRK31p9tbVToVIWkh8atApAJM9NgwTD0geBK1P/qRMUbgXCRhPPxweg8+87eIp
	JUJOFMIKlVYugTqgumk0FDAJ4M6+UKdInxI+0GNb0h61haF8IEQK3mQVzDnX4eXZmlchEJbQ9mP
	gxhx2ot+PvLaJUD6xlcrkIuDWQpjk90GhkqRi3rajDg1d7LtfjB1foKloFQcv5Bd2h1KCFzrM14
	vLWa0QTIcqzwpgnK/k7NaEYhjSFrKgW64qaFMakP01E17EtaWWbA6mJHi6mI/jf8e2heML6KtVC
	+GXs5ba1R2DbNjt9iYbK/HGDZY9mApBAkQRYcLIRxsoEOX4a4/z4i3BjL4C01+lHybPd3kjcsnd
	HNceoGSbov0OfK3m6Z1THuSZUJQ8BXGbAoydUxZLM/3oTvRruz5BLXliuEHeU2Z9A55bxI6wDZm
	c+xevLMDhj8zKVqn8d8+bDHrizZ3rEQHEzml8ZJqsm9iQIA==
X-Received: by 2002:a05:600d:13:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdca557379mr33516425e9.5.1797871413922;
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm268177705e9.2.2026.12.21.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Jerome Brunet <jbrunet@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Mon, 21 Dec 2026 16:43:30 +0000
Message-ID: <20261221164330.335061-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
References: <20261215224031.292008-1-tanure@linux.com> <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jerome,

On 20/12/26 18:24, Jerome Brunet wrote:
> A setting as close to the edge as what you propose here can cause
> occasional write or command errors in the field.

You are right, it is too close to the edge. On the T7 it is the upper
edge, and the default phases do not work there at all.

Ulf, Neil, please do not apply patches 2 to 5. Patch 5 enables HS400 in
the VIM4 DT, so it must wait for a driver that writes correctly on the
T7. Patch 1 does not depend on the rest and is still good to apply.

> Can you try the default phases at divider 2, without the
> tx_delay override, on the VIM4? A sweep of tx_delay against core phase
> would also tell us a lot. The sweep must separate data-write failures
> from CMD-response failures, because tx_delay moves both.

Setup: one Khadas VIM4, HS400 at 200 MHz (800 MHz / 2), tx phase 0. At
each point I first look for a CMD input delay where CMD13 works. Then I
send up to 64 single block writes (CMD24, no retry) to the boot1
partition, and read every block back at the driver settings.

One column is 2 steps of tx_delay, from 0 to 62:

  core   0   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD
  core  90   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 180   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 270   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD

  X  all writes are good
  D  CMD13 is good, but some or all data writes fail with a CRC error,
     and the readback shows wrong data in those blocks
  M  CMD13 fails or is not stable at any CMD input delay

So with the default phases (core 180, tx_delay 0), CMD13 works but every
data write fails. No tx_delay fixes it.

With core 0, I also ran 4 MiB writes with random data and compared them.
tx_delay 6, 8, 12, 16 and 17 had no error. 18 fails sometimes, 5 most of
the time, 3, 4 and 19 always. The middle is about 12, not 16.

The CMD failures move by about 21 steps between core 0 and core 180. If
that is 1.25 ns, one step is about 60 ps on this board.

> It would be great if you could test it on the VIM4.

I took meson-gx-mmc.c from your branch (c041b02d49a9) and used it on
next-20261215 with my other T7 patches:

 - eMMC: HS400 comes up with core 180 and tx_delay 0, but writes fail. A
   64 KiB write of random data gives an I/O error. On the same boot,
   writes work after I change the clock register to core 0 and tx_delay
   12 or 16.
 - SD card, SDR104: reads work, but writes fail, so the root file system
   does not mount. The same card works in SDR104 with the current driver.
 - SD card, high speed at 50 MHz (no sd-uhs-* in the DT): it boots, but I
   got 6 read I/O errors in one boot. I did not test the current driver
   at this speed, so I cannot compare.

So the T7 does not seem to place the data launch like the G12B does. I
do not know why. This is only one board, one eMMC and one SD card.

I will wait for your series before I send a v2 of patches 2 to 5. If you
prefer, I can send one with core 0 and tx_delay 12. I can also run the
same sweep at other dividers, or test a new version of your branch.
Which one helps you more?

Thanks,
Lucas
