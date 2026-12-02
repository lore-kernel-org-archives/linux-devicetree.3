Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187679;
	b=DNiamGM6ACxjw12RdUpH/GpbMj74WuiuTybiDcTIR5yNS+oWtjyP01Je7YmbUObeDhnB
	 l3l3riHHMoplMcyI70XNG2Qk/AJ6d7eGEu3l/1E6Z2ewUkiDjQ5ushfRNCNNNkcbQJGZk
	 hsIzVo+rAyBocHiq6AbpCpWSqBYIxiDco1OyQF+o1ltV7/Mh1OO2pyiKa9uTF2E2okGyK
	 48oxu3zM4wF4zSrpIYQ/sSjU9/NJXNN4ipHhEeDf66YaiEVMYQsm3TsedzEPU9zX3+owl
	 wMF47l2nWCAeV985Zc4KQnawgbQ8QHZTV6fz65e1Spuftax+k+OqnLuZjVxslMwdV5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187679;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=;
	b=QiNMraJbyb13Y2X/iH6q51fsiVrL/7cbXb0EcAQI3ZkVqaZO2yccGPM0wM8Sw+5ebUZy
	 H8uurUFnf8Q/o7qO1G+R6ye2th5/5qR+iwTYRb12sSlkuAvJeaeJ+Gsik4IaNgGeHFcN+
	 yZnw8fRh2lkFzdpIYGKHpyisv7HX8/HXGp+Mt/oHlXYU2X6TXSqBcaLFj6Avu2LUXQW0A
	 MeqGOZAhMLvzdLc1wEEznzduHTC3PihBjwPDeEkzdhnea4kFit2FXGynTi0IigsKsg5+N
	 Ya84OCcwXfpHZEIR5ny4lMsZBsMrHmnM+hsrFz2DkA2JrG3DdgwL8oJK8g8gsSoLewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LAWaW+Ee;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DD8606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DD8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LAWaW+Ee
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b595601695so52427767b3.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187677; x=1796792477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=;
        b=N2VPtp64AqX2awaFb0igo6HzV8CgXT7OgwhU4T+x/mkeGjWG4mI4qLgZ+AeFwSidXF
         dKukBjrTNBFN0a5xFC84ENFl2Utsr2FdhKvsD4VqeV5IqeUsYkUWgc+WDEZxbz3QQJf1
         aaFqFm4NYJZWXFQKVNNBG1N4yCbN4W33QS0qj8sqjfW57sRl5oqLG//PR8xxriM7xx4V
         eV9rvz5Jfm3vGtktcr053kD7pRRHt+ni1pr0Rl2SupWQfwZXyFirFbkvZAYM2e3UP1TT
         Gv8ss0B4GUg/QnpIx3DrLzczGSwsSQBsoOzfGtnSHOTR7+U2IpIzplf4NnakixbNSCvL
         OiXQ==
X-Forwarded-Encrypted: i=1; AL+hErHYROP10JKC533vB1h6IblkjH4NB7R3WS3iPR2HYyyelBN8d5EsYhzuw+B6Xc7s7VdMhue/YhkQPNWE@vger.kernel.org
X-Gm-Message-State: APuU4Z+yGjiAuRT6uH/IWtEKpwSs5nr+UO8NSCvxujIxnGnYZ4JV1OwQ
	TKqdyFZBpMCVKIDacHn0Q5eXlbflcocMLyqPeEaBaJAZHMMD5JNaFZAs+fsvVOkyERl1i9Hbabp
	DOkEsLOQPX9hY3sGamjh8VTtXfgdixhh5oBUgjmPQ9JH7S2T1imv+5Tq9M6z8a8aq4GxkjGrpVW
	en0z20GZZwfOkOZu0ngypEJ1T9mQgcAkq6Si7IbR8EMv28AP+mLPZqRsftldT06br5C1lLekmnG
	Rc5SpFv4ZreZHfFpj8sHA==
X-Gm-Gg: AZFdTZeSrgbidkVTN7iZNd7UcRXuPa0VzkrOtDI49IJjFF0bfXXvGHFAlzzReVuSLOZ
	Mm14ES9ByrcEhYB8PbnmLrVVprB7pKTCYimNkQbeBF/Dmyuylvz62YWk3+Wpl54DlWDyueK49S6
	tD51E6zZwAwetGVHNCRXe9ZsCSc/vWthQ2I087x+I32pevLRHlSmcWl60qjlmZpwb71ysi3dsm7
	uCVAb6X1pfbznvZwkz1uoaaEShxGzzJQ5cY2GGfyX32UfoNl9qV41Rml2VctnIUOm/KRlOJuRQy
	M0BLM9NEw/oL0Tl/MdNh2Sdv+j1xrRJzzVT+KwSAmFwaLNVqauUz64v2Ly7aw3S0MkuJsE62GAX
	zwVdakzoNmUlm1UZZ4q32wAuwXa4Ej4HDG8q60/yQ55W/LRR5nURLM4IK75/uy8foxmtG76M2/0
	ORH26M1Lh8huJXD5WSuKjfjr5V2mwSDXH+1mkL9fDzDKs=
X-Received: by 2002:a05:690e:14c4:b0:67c:1c64:45f6 with SMTP id 956f58d0204a3-67df441f114mr16214595d50.67.1796187677053;
        Tue, 01 Dec 2026 21:01:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67df333de76sm266599d50.12.2026.12.01.21.01.16
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso256369471cf.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187676; x=1796792476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=;
        b=LAWaW+EewxjQB2DiOGo0U75N9Is2mOsXDhLlWT83ey2qVZnbQVq/FbJf7ZaOlAgHoL
         yEgj5vLbwhUbmLBoP2FRoA2bc8M/K5pvM4BCrDc3KsRnEaVGL0aKEsxpsCrdvR9PmFCE
         JEh/BhPceVegY1N/ibOwDB37s5PkN3pjIfnqE=
X-Forwarded-Encrypted: i=1; AL+hErGPq6H5GUB8dQ1T1j85BffkjpqLWD8m6rrlTPkMQzo9QO+FOOH6/pwMKzcGpYKyy6h3eZgCDMoI5ZjA@vger.kernel.org
X-Received: by 2002:a05:622a:a90f:b0:55d:bc9b:ddca with SMTP id d75a77b69052e-55dbc9bdf6dmr360680091cf.72.1796187675753;
        Tue, 01 Dec 2026 21:01:15 -0800 (PST)
X-Received: by 2002:a05:622a:a90f:b0:55d:bc9b:ddca with SMTP id d75a77b69052e-55dbc9bdf6dmr360679871cf.72.1796187675369;
        Tue, 01 Dec 2026 21:01:15 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2954966385a.38.2026.12.01.21.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:14 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 15/22] ARM: dts: BCM5301X: WZR-900DHP: specify switch
Date: Tue,  1 Dec 2026 21:01:12 -0800
Message-ID: <20261202050112.4063574-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-16-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-16-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:55 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
