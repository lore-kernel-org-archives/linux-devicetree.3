Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517203;
	b=u3ZdVrvKBlEZP+7dCitYLp9d1ocs2NJWk1xoTjcxBO32CX9XoNzwbQ5QHFDOfnqxBFag
	 8H59z87iMTANMXzBBeVH3ao/TTRdsKpTxNbEQ8fNms7BvTRh8RpQqUub3vKVxmPsBSaW5
	 qgqI6K350PKdYP5BDsM0fruPSRf1TySelCkiUKbmcPkaPgPugsYyr70qCKTypXq7LKxUQ
	 jjYypz8xySZA7S5kkAkGVIyd9bSSfSeKyILTdXCr+bmMEvtDOc1lyBva6qOsnqHmdSAeQ
	 Y2Pyu6op+xFhjXCTWPk2nOq1wY55yI8GWCP7x8wtRrF2FVrMLj2OywIy3QBkq/V8qlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
	b=d+1yZxGt3j8RZkn4FLrXPIA794aOYD0gVmyuoBbd8LqFx2dAuJp5zFAgTYAAH7NeRVte
	 lq2Xea5UAi6Qyz6UcCOkp5ksUaTbYbi/LVhs4fMVl45Ag8SXdYaH/HrS3FeZvFe2M5Omw
	 VNbh1hBbXbno9o8QMQc4aIArswIx0FGKFMMcmimYtCsqG78zXKg55QDxw5LwbzorI8Pr1
	 Evf6itnOZpTpxje1SNvVu4gT1rrvVuG3y9fnSG/ALWndv/nlC5qRHS2WV82uAp+PxFXIU
	 PYojYkS88xcagnnElUSS7kQVuFxNtQfjRjZs2F5KlL5e7pF/GNcuWYAP+3QiLVGCrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QF+W6wxn;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF872606A690
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF872606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QF+W6wxn
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38a2a394335so7778146eec.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:06:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517202; x=1799122002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=zFEX8sjW3zaqNGwuQuVxWUH0tbYfo2MRhC96fZy9mQm4rSIJ3e9kvS/uvhkbOOC34Q
         qzTv1F5X33mmVgmyau9uVGWPlZDkKJYNsbDMdENwur4MnG7hrjOLKPOwj6F6vsZL/aqm
         NrQjkqDRZoRId84fpe86CzlfHRub2rzRgYPW3soJMWMovTKHX7VyfC743NKjPonkt0vE
         GKMGMMoG2Jmq6CKWGJ0hMdJGkBvv0Jog4/I3/FpMLbSLwIk3IzuKS9Ghva9cyyYVKCdb
         w7xDYv/oD4c3kuzPPhN+Y9hVNSsXMp7Wkc4UvzVO8YKK5MoJQ5MA6Os2gGVIFVwKJbQF
         7Big==
X-Forwarded-Encrypted: i=1; AL+hErEW6jHdyQxWt7KqL3+T4ipU71yWHDpl5+tNKjhESWZ92ftaexRDjmUILAQv4WAR8aRuPpz8dftIJi0J@vger.kernel.org
X-Gm-Message-State: AB4q+uFJsL1O99Sbs7NApy6U087W5V8wVTyjiHf81wm+a5NLXngqrP+Y
	k4ssWxIpvaRhMToEadqFKRXtHCniRIC2npRjV4JFl356DJgcSqQo4L8wYKCxKyjzZdbduEdYY8t
	LZSFveeoC2aa5ZHVBJtrT/DcvZKjYKZqoNudquNHy2EnfJ2vFKYN8W+57aePpj6bl5w846FvFWY
	auhEo7rS8lAR3H+5+sTeRCUq3nMMbBlPBmJkywNWmrXoYsC14Ha32Ila/v5ATXgV8/UNs98aDG9
	JTZ6VvgJepRGi1Q7gB+AQ==
X-Gm-Gg: AZFdTZfEaTUO6/ZCs+umr+C/d97lUONQIwygBiUIURQmfPKCyoY3o2EV97zaIp3KkSd
	2un5cttaF1vP/pGsAQd1yPVIxSi0b580e0/PEsW0VewfcMTtMECtIxV9lYrUoJAOBvVuvnEO3/a
	/HNB96/M4pWzVm9Mra4cBK3G8NgTAJmCARXA8VKi7Km3Ipvp8BpqosONzEIEYe1W//tmPDzeOyb
	7LHINX1w1wmt8JJ32O7yD2PHKJB/NGbxwehP/QoIkBkVR4gKzOw/dugEizG3S1k3uVgyQeZKEpD
	YUVlozQ86nH/4gdxwWq+jQ2UC9sP96fj7d8DvHZPFWO5WamKY2B75SpMHHzKFauYBuo97mMiKNX
	YN7qlNxztEjKb2jBaN8b+j8EHEN9Po6xnX6bvmjAQ3IyY2w3BFPBTjgDFLKxy+j+4UGtiIMjiwO
	WBfwjm4WAq9XCAWPs2j38B0Ucfd8gOcYnzA8cBZCt+yWMuPr6E
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr29441740eec.24.1798517201794;
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38d387cb0fbsm361314eec.12.2026.12.28.20.06.41
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92655275c73so83239176d6.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517200; x=1799122000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=QF+W6wxnmxhEzSUJZqORZVk8XMG4BN+9XSsYpYeHq5gmyc5Vfrc+amHGJWxerFQ8Ap
         /XWncv3+AyV1tbInkHnBn37go8wtSdxhi4Af4AZg1u8nohkmAz6v7poBv9bTBKFZGAJX
         YgARKHTrQzgtBRqRH6mfYuqh9t17YpzMz+Oz0=
X-Forwarded-Encrypted: i=1; AL+hErEjRU2wCh1tNV2tkSYRyPEVDWUOxtUVXY3R/tiub5nAnPaJswuOGITxI+8yJM/dXbrRsmZiqmK64D9e@vger.kernel.org
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778586d6.21.1798517200512;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778146d6.21.1798517200081;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm246879936d6.6.2026.12.28.20.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:39 -0800 (PST)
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
Subject: Re: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Bluetooth address unique
Date: Mon, 28 Dec 2026 20:06:36 -0800
Message-ID: <20261229040636.3480591-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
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

On Wed, 23 Dec 2026 15:49:07 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Since commit e0658261d1d2 ("Bluetooth: btbcm: Add default address for
> BCM4345C0") the kernel no longer uses the controller's default address,
> which is the same on every board, and without an address from the
> device tree BlueZ lists no controller on the Raspberry Pi 5.
> 
> The bootloader passes the board's own address in local-bd-address, but
> only fills in a property that is already there, in the node that the
> unnumbered bluetooth alias points to (it does not follow bluetooth0).
> The property was in the first posting of this node [1] and was dropped
> in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ [1]
> Fixes: e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C0")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
