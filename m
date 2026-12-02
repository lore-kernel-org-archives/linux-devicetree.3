Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246651;
	b=oI35d4cUyShOTGjNvmkHf/vdvolHYCYylwRKMm6t2EbnyeHOFxNgYMAAXXZhBapXbvip
	 1N5hUQHRiS5Iaq7ydHCCWf8MVg+Xdmp1xb3X82G0zUVixukfgIGzRzXcL4ggw5IAa6cvm
	 ARxLBKvg/p3fF1YPRhe7LWDhNVufDEdrbehOYK/oOWMcX51vlhi7o8LFzu5vG+3+/fncC
	 aT2FFh7uprIu3riAyYOrmUT7/h9Mla7Vc80GfcyuzHV+tu4VMU/y51uXCRDN/i67P/rhR
	 emypYddoeGvLCVR8BtkyE0ni+DDj0zLBLmy4eyS3YSLnnzE++H9CVEB+yNi4YY2NB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
	b=cQ5nbaULj+eueXNDmPVRs35SrwdUqX1URB/WIVcu9Igwubpk9PH1GVUcg4xRyrTt3Zbo
	 PWC+c6lVtu/HCCyI/U0SbTwk552+8t6ZlJMVm/gchtuhfWviFfUWS8GrNHLUpcJEARDFj
	 CHTUA8Fq0VcQTgFoLA5th6UZHL+v+QQxuIyY0IAh+UCjZIlfGB9R5w8gxBAaqHl/LmWP3
	 3dqvSJix7Mp8XEMAQVa5ASRlHOEfi9AE+NOlmmt/C+yhd24zH3GIiMvCowqwVv0FKxtk4
	 JI1xx6g1nkyAbHGSVlKTZL6N5/IJVdbw+MEd4N9kJe90Azo924i1GBMCup4mskwxLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oakwQN1b;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437BB606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 21:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oakwQN1b
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3509695e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246650; x=1796851450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
        b=oakwQN1bIxP8Jg6rEbwkGe0fG6jruAuEuBSRGbhUWyIkNbXTfZZuIflBsUVZSM6vXM
         wRZI570YnbV7wF6VRFtx9MuJysCyX2VGTiIo+3fD5LGPbQlA9JOFRfeo2qWw36ljfds3
         YbFx/M7ZoDx6BHjra4yNuqpzywhMIAGhGaILcpE3ccgI00Al36cpg8gU9Axgxl5gggPD
         1kD5ulyP2WQdappZ2nNjJo0nsvscgnNP+r9UYKN9Z1Yw2tUmuOE7+7y3yr+3TBoAo/Ed
         Tw1UQjleMqGFeWmU7aurpbgULrjaOz0nA3oE2VfN4U7WugSFSOuJ4F3XJbtKyuDC8UI8
         KBFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246650; x=1796851450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
        b=mlLA1oy18qdrA/EH2e5dBVkbOfhNCxQ/PRGAZ/ofgN+KWcRC41lT07dJaENrhdmAp5
         c+BLUSOarVjGQqQAVq9urQjW5ZF1/a8oMqW3R9teEUooyDRfzrpM0ww8RixX9jWJsPjS
         rWrDw6T69d41uv15/39I1yZa64wx/AKxmbTyR0M5tvX8dWSAlUKgUzcAXHnhFvse4p9g
         3dxj2bQk3fb8DuDIYwr2xaKV/RP0PJb2DVsrQzQZ/PBzxlRGbvwynbEdgQ/rYMy17tjo
         hWwdcctvCIgHjaNZXLAWbswMV7gK9yAPgIQJxviFWaiQIgsTfcP4kguGnfFAaH/qUust
         AxKg==
X-Forwarded-Encrypted: i=1; AL+hErEF1hz5x+Dc4Lhr+LWIK8Wmecxsv1l6+ZYuwA+XEmR3TsLIEnX8hDyBVbS0uyln0rPRH8ftK1bQIMoJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9anrPpuhQEgnGp2iSZSOe7qNp1YtQ+0Zw+VWh44S6oG2Nq5qQr
	1Jqqjp88uLATWx5P0e9eLmGBi9dzB/LHS5TurNF9NZwy4SOLiOFmmcaS
X-Gm-Gg: AZFdTZfQdPLgMr5FVvxBg0XwvRxV2h/lqgG+5BvelHjLSoDdxXEHRgguYprC8UA+upx
	dWvsbHkQo8JUgmBYCJZDbyyFFhOxZltncDOBsdyFSJQAbyxHuxpcr4hf5z8rBsvP4IC7dTLToJI
	13x8k2+tlm1AdnYekMSLXrFQ2XgR2XzVsHbI5KjrytDHjNApajP7/gxYFf5gXj4LwZpcUgIVFon
	MZULAqNA4gx1MV/eSzMhZAcIyDq4PFuzu71I6HVkTnN4V99CC4RmNkKSKyPNYEAQe6NHuIkxD0u
	LRSsDki5isZSGJQj+uAAEBbocprQH5goy+oZxb0LWkMArI4VetesEQLEI0i5qqxAXff26if/vUL
	apTA6Dx6PRAJirPFvjFPUDymLHhBlTRur+jlet77U0cHfCnALJ8uSS1orF9+DyaKHTCCV8/4L2u
	beaVlrjQhgU4CGheCR0HVknyMUN4yKexTCTtEvLgWBfpuKtlSAXqX1NCLQ7sMbcO9g7jFv0apru
	A2rLY8Inrfmbz74jDpp5Unh11O9LULK2SqVixYBO4WbJH1m6De2usm+kXXVHv8VfC9boph9g+Zu
	rnzDM5/lrNMYzs6nItlUoX0QlgJNI8zL1ewXPxIM7Xb2PMO4dClR3VryzVZ/pHO2Y6Nqeop4eoR
	ajT13BRaLC4v7GuqizwAwNZmiu0LWxTxfiGRsL2hvChOYpoxt84jl7qt5EginYjHQYkkGfPKTnM
	zLuiwlOnEzwcAvSg==
X-Received: by 2002:a05:600c:46d4:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bbe19926c2mr554795e9.16.1796246649761;
        Wed, 02 Dec 2026 13:24:09 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm17200045e9.5.2026.12.02.13.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:24:09 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>
Cc: Igor Reznichenko <igor@reznichenko.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/3] dt-bindings: display: panel: ilitek,ili9488: make the port optional
Date: Wed,  2 Dec 2026 22:23:55 +0100
Message-ID: <20261202212408.3031755-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
References: <20261109160706.2272332-1-romain.tisserand@gmail.com> <20261109160706.2272332-2-romain.tisserand@gmail.com> <20261110-comical-adder-from-saturn-8c8fbb@quoll> <68b5a51d767248a71c050110d5faf6c50c964d50.camel@icenowy.me> <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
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

On 11/11/2026 11:28, Krzysztof Kozlowski wrote:
> Yes, the same for Qualcomm. So I actually wonder who needs the change here.

Sorry for the late answer. The Allwinner sun6i-a31-mipi-dsi host needs
it, and the PocketGo S30 of patch 3 uses that host (A33). Its binding
has only the input port, no output port for a panel endpoint, and the
driver finds the panel from the DSI child node with
of_drm_find_panel(device->dev.of_node), as Icenowy described. Panels on
this host are described that way upstream today, e.g. the PinePhone
one in sun50i-a64-pinephone.dtsi, without a port.

The S30 board devicetree is not posted yet; it will follow with the
panel as a child of the DSI host in the same way. With the port
required, it could not pass dtbs_check, as there is nothing on this
host for the port to point at.

The Rockchip and Qualcomm hosts keep linking their panel through the
graph; panel-common still allows the port for them.

Thanks,
Romain
