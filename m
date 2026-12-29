Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517178;
	b=iEEK+k1pUQW+Pay9kAKZ1kGzpCmNYjUAyoRjV/Fiuvky18D09L3F7/94AAuQOYl2JS3q
	 ahRXXsGAaqL1Cqroq/cAqzTxQdy3Nj54x+oTsoLiFwoGp8by4pwZs2ocFbN76zOUAte/T
	 2RfY+0G8ABNi93fg0AJRQWcJHV6+rJ/oDoQI0qLibJHDeRAcahBiE2X+8FF76/Ywz64Qk
	 XqdvezBz679w7tbQ06q1nkkwvZI7V9rplhLndz2UuXVyq7yahJQwxOEL1aA12IWOQTGcU
	 UzwNReCH30qKUWTv0D2+I2RvHnJWc2cm8hlSzg/XubCJ4y2VK7HsAycum2PgioT8hPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517178;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
	b=iqf+yr0mBOQh9BcJ4E88hchmZbJ9V8SIHdxm6Zktq0/StXyKEh+01IsyuOxOZwwKd3dl
	 UCHqp49+f6Xow1V4cd3YTZMfiwsPOJNggctme6KeXZfdQMqPJhaHHqQ9IZlSXsC+hk48q
	 GlS5eyrlc6igNTh3FT6ZIsuJ/4EU9gUEi/0JKOiyV8nJX4oqJZeuj+yjPCy/MjKxYtTVL
	 FNzOu8Vp2VRSSmaXv2YhU1QORuO5bwrokq037z1CMfeJD1K3s0kYcDxHJ9sesdo+6r7tG
	 Z4KOg8htMT7GFzLJER5xvypOEbTMvIk1z2wzJQ1cQzoRtlWX59vcwwdB6lKWZ6Az0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aNR6FIu2;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DE3606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aNR6FIu2
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so3898105a91.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:06:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517177; x=1799121977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=gbktM3kkBnszDHHMUCIA5Yje+3zigYF4T1afUNx7ZRVnk+dgmRbeCX+jEJQusau+yo
         2jZ40tum+JgeUdbyv+pCgmRk2g0Gn/nh0gOJb9pASO0ImHelOT72+/S/BLj7YOh/+xwp
         tp7OR24gTcBUFXllMkL7SVOmxgy7rke/zJjozq49bldz6P7+LRf6zlDbcct5IZGrKaXg
         iVs7YLS9s0291rxh4O/Wi9KqfqnFntxeZ7DvnljQtrB3uoMe3mFaTXfetLkerZN22jsY
         UD5x5X8q38XJ0zkS/r3F4EDbrcycWnehG2loKKE+T7SUzsZH3s6jpZ0beQ4kHPbAMPEi
         Nfrw==
X-Forwarded-Encrypted: i=1; AL+hErEvX1cczOBzHvlMqF1h3gRKVXCf/jssWqQY19Er9zjV9UOiq7b9JvzoGJyKxqxrDvHw0OEyp/s9qBDn@vger.kernel.org
X-Gm-Message-State: AB4q+uGOtR/mw5eHrFGfYdk0RWZMj+L4CY/UoXfiSOU4gu9B121WGEMj
	fDg3/lCVy4PVf0JRD81y6CkAJ7VDLQq1et9UpNs5tSi8D0bKDo93YOmhGk4SOZU1CvkC4Dgi3qs
	Fzz5Z5Ohax4rnJehREFHgsItl3XlkoM9BPeZgIULj3opeW8S5BZzUoyuiT2cF9YxMR735axhEE3
	hj4MwldZOLn265BbNMm6c0TND6+Z09EZEDThyJi/HU67Kf9pmuOTmBv6OTsBgwqE6TIH86G5gNm
	ytT+HfL7AnD5Ta9tHWT3g==
X-Gm-Gg: AZFdTZd+/diNp1ojwu8sok+S7PeN9cDq4jEn88m6BjAwy1AyC2j6fHNwl7aj9u3sYcJ
	s6AdlRLd/DQePEMzPgPBEU9jUcdc0U/Gl0T4ts0EhZzYkMsgUAhuLuIvmntTJihAO9zHkbUYJWu
	6y0iqwNb5OZA7lscmhZ9q/hborCHZTfXSsbbr+F3c21Nx/mOw+0bVqJrJNdvcKfP+Bi4nCO+h+k
	ABKiCZ4+wN9rKhDLCEAlJxwaRYRyxDRYmU4jlbwuKgneTr86bpkbWvNp8uvZfgqNLj4y0JekFHr
	OOGk+ccJoYCacvJRBmOLESCHCt7u46o7Zp4t1OcRbZJ4l31JmwB4ua3LjRvJGfAeZoM1u1LifbP
	RE38xCV+Uv/k6fAWqIKGbRsQRksxPxf67CH66bp1cktRuGxxNdKF+nh1pYxo22TeMZG5Zg0zEYT
	E+twu/dpogD8R9/4/rRhnsapTLk1EuKIHIlevtRvAP20iukAW6hcRCmg==
X-Received: by 2002:a17:90a:cf01:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3bbbb49107amr12237799a91.12.1798517177204;
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcac3f49absm1478537a91.0.2026.12.28.20.06.16
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75e01so808795885a.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517176; x=1799121976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=aNR6FIu2xZNfS0UjausqPV0dAQDFQMa1M5087TJ7P9nsyx2FsGaqXeq7x8b2zb3QJY
         ufnip+1uordRfwEe3FuW2jNozZEvHjRNxp/C9VWXKhoH/a6Vo0hTRvWcB+wRTLBRtW+7
         zWeZwaU0UZshEarGvMEFHd194qnr3mqSbYZm4=
X-Forwarded-Encrypted: i=1; AL+hErEmumgmMkOP7GNeLuBPjSg4XXqlh4qBfauBo6wGRRcyAKWJcLp+iFeFtxTxEY6+Eas8HtX4Bfc8LDvJ@vger.kernel.org
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962501585a.4.1798517176042;
        Mon, 28 Dec 2026 20:06:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962498285a.4.1798517175559;
        Mon, 28 Dec 2026 20:06:15 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2066988485a.38.2026.12.28.20.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:14 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Stefan Wahren <wahrenst@gmx.net>,
	"Ivan T. Ivanov" <iivanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org,
	Luciano Nery <luciano@lucianonery.dev>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Will Martindale <wmartindale@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC address unique
Date: Mon, 28 Dec 2026 20:06:11 -0800
Message-ID: <20261229040612.3480376-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed, 23 Dec 2026 15:49:06 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Every Raspberry Pi 5 comes up with the same Wi-Fi MAC address,
> b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware.
> 
> The bootloader passes the board's own address in local-mac-address,
> but only fills in a property that is already there, in the node that
> the wifi0 alias points to. The property was in the first posting of
> this node [1] and was dropped in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
> Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
