Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847915;
	b=oirEMex1HPV2vMj2Mkm+NuVev1Bf1a1BvfeOmULCKVddSe20k30CG5FVPbVuJeNTXaCD
	 v6YHWrori3rIiGLALU34Q03jZTbnagVOpywXnZ2gXvASviwFvPrVxzbGCyyxGAPsLrMe8
	 EQMkF2eY0ONGlnQWuuuE4LAxFAilk248rPjvU80G6HxrVcupauK/ZVnVhs4TSOYdXkyp6
	 9W4QcJJlDfj82cOcTlrCt1izAsXGj34R3xwVLwT+ACrspx1XyQIkuZz8N5vdPPnAZQA5f
	 w/GSlJxeUvTQxTo9B1FaJtsYRhQuTRYRjlAJaC851xORnNGYxg8p+9/X4DrIeFRzqLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847915;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xx3mcHcu1mIQqoJCuGbDcgzDTmJo+BBm6b3cU6KEfXM=;
	b=Qh6VpIPzAAlUiW6zQlgaAoUX1OY4WP188wMpNWoxGGiDtfGPyODCzzaoWP2hcz4+ZIS2
	 6tmJnJHRjpdymRk3dhTHf4QbA8NeqqOhz46owJxDoorl2kelp/uW+0zEwAd+U+bSTWc4E
	 h0GXRBNurdibXFnCxz7Mtt50x526hQ3eNzU2eNMBZ4gAyjsk6QlGdS14pWH2giq7eOCBZ
	 opinuesHv/DS4o3Y6ukieFUCj7a9Zm/wHE1NCMGpmAbmLtcgflYytQ8jSoDvPpJ5MKhzH
	 POH02YVlHUADl8cVz4J/K/VqIERESMCEclPn71utq5sbz6HCsZVtBAxYjynFhUUOkIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DmEzYNL9;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF817606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF817606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DmEzYNL9
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so711741a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:25:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847914; x=1797452714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xx3mcHcu1mIQqoJCuGbDcgzDTmJo+BBm6b3cU6KEfXM=;
        b=da/SJigaZtaq4oDYoErcY1p8RSwYFdk7fUJ0ZxzPujvyl2xQ05hjLMi3b9eguOqVLZ
         qkR9YMktKKMSRsXbByeG87THQPWZxL2732WisfuB1fwgiDmdqeD0SFfkQJU5y0toEwXW
         6i/1eVeJmk9T7HjfqLOZhGtgOOqSBtllOCjPutdoiwxQxM/hqu/mSNiHGXelaFEVyZtI
         /RooWTGgF049wKfGlE1IcNx+jgzBV3K0+rj+RVLcgDp7Cc90ZKYn1ElUKj52X3sQ1n8K
         GUUo7qFnloMk8PF3Wx/5pEIkF1Va0CqCoNFu2wlbvXMM8ZEwL0W6Z7icRqOu220Hchuo
         22KQ==
X-Forwarded-Encrypted: i=1; AL+hErHS8RxwXekdPoamDcuihVpCC6S5Kb7OfGuHgMLO579/UD9KKa3HI5JbrR9Y0NZjqPk9A5AyfDH38f0E@vger.kernel.org
X-Gm-Message-State: AB4q+uE1pm6GXltYQobYvGREbXkAu9X065s+I/2r4pjMsHhF0Rr1Ld7N
	YwoexKy9Ae+2Vsoq2AxUKgkZzwUFNQirgd7ArkSZb9MLykbXm1bsv/QSq8cBAo7pH5DTX+Veek4
	xlc/c627HA4/FK+W4IAEKQBX1UqMIwZY60hRRwDj5KZCtS2+f0nPMgCIYGcvqFCdsF7CXSG6X0O
	oqBlbCB4H6LR9oiXZtj2QRT1dMn/Ktx73ISJIxx8ltUtzBbFIZIpfZXshOhtQXUgec+Y+ow976p
	rasytyNCQP+3HXpbxEQFQ==
X-Gm-Gg: AZFdTZcTb2Dx65UzXrwMSzF9iy8D7i5hP5yomB2688aYgz2Xmv31+FMf3HAnyCBF4Mq
	EFo+pW5fzr/d6UPAilSvk+3svHyVMZLcqdaw5MuRp/MMZlUHdf1zRn/sBkk8T/2hY8YUgJtrrP4
	ejNyAkZLzXr6UxiJw8YpsH0+v3mY0NH4VrUwDfYhgbP0KFazvUC+wFuBGkzmiT1kNHDV2Rh7IvS
	fLinNRerBiQpid8q2d4Sp+WoZYnE488nXE5ROVvFlr044xe/SFL2kwQaEFAbfiGeFDhBk0xPmZL
	u23oT4UPP+Qni+/1ZCv4BxFQ7VA68qTZkgCTuW/q0isbPcHwqwXXMGqffJ236RFOXd98lk4+W4H
	EhhXHvUqqJAStMq5EzrcRkcJ6RbTRkEA0WFVz68VgEOHexLrYZmHwJ1m+gBcVF2LnAg+9JHzFyJ
	t/J2qYp5aVg7RS+l4KzTajMSpbhhIVajGQONWlDqpB
X-Received: by 2002:a17:90b:4c50:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b86f8582aamr4246652a91.66.1796847914001;
        Wed, 09 Dec 2026 12:25:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f90b6cdsm53708a91.3.2026.12.09.12.25.13
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:25:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so891661a91.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847912; x=1797452712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xx3mcHcu1mIQqoJCuGbDcgzDTmJo+BBm6b3cU6KEfXM=;
        b=DmEzYNL9V3eaZisSPSVBiBhwXPFmxWtgzYFCeW8syMKoPCS3cWpgvtm2Yi6DA86myW
         azlymi3xUoBm4EuXZ+ST4ImNpmJ772jq1tgtYu/S5pw30bL0sHTaMaTyVOJCQSvMGlQk
         rYEUEZ0khhxx7q5TKYF9QkMlu/l+G50fNIXI8=
X-Forwarded-Encrypted: i=1; AL+hErHB8ENgqDXe4ZP8+etiXGfR6NLGnnr3EZX9rER6KrPYYjle8fKbFf5MAxyxtasx7yacRJ1wNPVGLc1y@vger.kernel.org
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr3763552a91.61.1796847912431;
        Wed, 09 Dec 2026 12:25:12 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr3763530a91.61.1796847911958;
        Wed, 09 Dec 2026 12:25:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm120089a91.0.2026.12.09.12.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:25:11 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 3/3] ARM: dts: BCM5301X: enable gmac0 alongside gmac2
Date: Wed,  9 Dec 2026 12:25:09 -0800
Message-ID: <20261209202509.1100915-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207210426.70691-4-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com> <20261207210426.70691-4-rosenp@gmail.com>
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

On Mon,  7 Dec 2026 13:04:12 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Boards converted to use port 8/gmac2 as the CPU port had port 5 and
> gmac0 disabled. Port 5 is still usable and will be needed for traffic
> that cannot be offloaded by the flow accelerator, so keep it enabled
> along with gmac0. Port 8 remains the preferred CPU port as it supports
> all switch features, including those that rely on trapping frames to
> the CPU.
> 
> gmac0 and gmac2 connect to switch ports 5 and 8 on every Northstar SoC,
> so enable them in bcm-ns.dtsi instead of in each board.
> 
> The base address in NVRAM (offset 0) belongs to gmac0, so where gmac2
> was using it, move it to gmac0 and give gmac2 the WAN port's offset.
> On boards without such an address, give gmac0 the WAN port's address.
> 
> Fixes: 9e649e0daaa2 ("ARM: dts: BCM5301X: use gmac2 as the CPU port")
> Fixes: 7d53e394bbe4 ("ARM: dts: BCM5301X: enable GMACs in boards that use them")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
