Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187682;
	b=iY1iYfFzp7sKyB9WS6IS2ZV6QHcVEO+YJxBjf0rE+vfg/20opFBrx0qLbnBwB23fgERc
	 IFsyEU2gHoBDfRxRCLJe9un+sm+t2e4a1r73s6pXAn5HzADcy3ExNWJxpa2vMWClzoU38
	 s66tyAlZeVwG2jmy9uF8NBXrKa1NBe0Cr7/KgVyEJlDFsz4TeaD7WlLpdAsk1/ugK8bWT
	 biypQCrDvacm8iAhfhctkOvyekhtwCmMDN8wjd09wTBtb6wzlhlr7dE6zyW/0QKpy3yOm
	 SHvq3U9uyQ3k714T1V9W4vvpPS1TksXPUCy1qTuKl0RBqzNrQpJs62/36pwEP8rBEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187682;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=B97TEWyZiRFyoF6KiqD/CDPcd0Sem3+CkoiRLLp0T6M=;
	b=ZMTu/ylcpwLHcszm8zz7bPtVAePMV0lzGtT9N/0QrtN/7UFPJE2onsY2xz3PUWgoE4Sg
	 SN2J3sT09vXukJHZ2L9CK5g9vWDtbwoj0CL/FZK+pPr1MtUc3nlaEFYozR5xw/8qnUbbi
	 5cmMA+pzkM8tfPnq4EG69sQA9hU2z7W9d63GhDYBseidYsE2pIDJpYHjpXF+88DBjnCoi
	 HC5g3TRorfQthJ/tDNubgf/rs/aYu7mBKqa2Q/LSMAvQQnKn5taGb+NyrpVhGRPgWUBt+
	 EPfz2YTXHTb4FXIxjh6TT5O00bpRhbZbAo6Q5fLitnwJaKXyE0oAXRj3eyd1zIs5cYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="bH/UQwrw";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22673606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22673606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bH/UQwrw
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso6125795a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187681; x=1796792481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B97TEWyZiRFyoF6KiqD/CDPcd0Sem3+CkoiRLLp0T6M=;
        b=bRvcDY9FaPaJMvOHKfrHkx+krw+PBy3jgwbutQslwl/cgADp1R28DYKmO85qRviMIm
         zQNx16Uopqw2hTRLoCR5a2usre3vb2Nt97xBdtcpuEuk3ueNc8WiiJB6QwrKjy5UUTCO
         poDYuIlUbgV6CmsZw+nXDDdrM6XoaVmiacSt2St3Y/mYkc8vgXFBcdZX73wZUbo/Kisf
         qhpHtiMQSEBzzkYqFRzWNnNGb5WiMC50JFhcGRIuivggDU1aroud8k0/Ti7Q4y0HRmKD
         QAJ2Auo4Vn1omkpkUbTnRH+awyeiia8rlSYR2WOFearBLHhOY70uqNyCDqApJNG48uef
         C8EA==
X-Forwarded-Encrypted: i=1; AL+hErHcLtk+i7heUSoCqtqZoi0ypcMtdf8WFL3LOVnRsujJYuDHUWAPlJvOWWVKmfj0ghMb51DSwdbrbXUk@vger.kernel.org
X-Gm-Message-State: APuU4Z+3w8r21k1+mTzMLQ18K8VKy33SOFt00sahtJ3OwXt0xKjRkc6m
	pn+t9pszlsgnU/W9G1ryZRgYdUY+qdfG1MbDP3GYFKsrHxUn/Pd29PhKRa3eeQmIHD4O6IWR/lS
	sb7tvAd4aBtXPn7y30UrR08bwibaB8O2X2Mhmmx1h7+pGu8PdymRcpTHy8mMNLBHleEgiMKEf0j
	BP9ac41IQvVFYvFeGDgQZYFYcsTNf4o4qGPEJDO/mGTVSmSOeVu9kgZGLYL3ECccOJrSiz73Iyg
	ceZLDgn9p5aNYkF2jiFqQ==
X-Gm-Gg: AZFdTZepiNesp8pI+5v1qZbbOkEXuHklxtLEFt8R07KjhunAH6KlYDnQWI6MMLOB4+Z
	Hygv2033xmANb4Gvdi5RePmW0Fnt8TfEE1M4uhRAZXfEDuLHSNcQGD96an5Yzrz57tK2pf4G3Vv
	ekkIfPuthECHO1+2bo4kg/+KExNHPhMlMz7pEiEh9WN/yb4Un8tPpoqxuemZyQjYIsEk9VVA5ao
	YCSY93riz359YyfR6xJumQ0IlmpjjxGCs/BITPjSR5Qyjo0hIRr47ie8ULsKCUEHlQ29MCJD4Eb
	+UfWbuP+bmZCU3ngQEPo44JcwM4ihkpjTKH6eNv8n86WAJ10Dq+nlS0dWyj02zEBRwvPKfEd956
	78nwkn9v0GiqcODfi1GHkWKfciXC6nXLKWZ1+60q8+mseFu5vqOhFIsLqilHahLcn9x0nDOMxck
	TjFxBL+ZZvcAw4r962dKum16ckEHrOmlfWaqGAi2L3VsU=
X-Received: by 2002:a17:90b:388b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b41c982e09mr39552500a91.66.1796187681207;
        Tue, 01 Dec 2026 21:01:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b411775fa6sm26175722a91.1.2026.12.01.21.01.20
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92135a58c91so173161076d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187680; x=1796792480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B97TEWyZiRFyoF6KiqD/CDPcd0Sem3+CkoiRLLp0T6M=;
        b=bH/UQwrw2cSh7UNZdYVFrVo+8xKknWswy4PqRooeeUrl1mwiWeazRCRvimmkjPqpcE
         Eql0lvHfVlgxT4h5Wl2sOOBO66is/XGAqpgBETQ/aFiAnwAKNtH11Q5vDI8o3oDpbLL8
         FXvuoSdx2d6Ufyz9ogM/cpD9SAlsMag2NO1Qg=
X-Forwarded-Encrypted: i=1; AL+hErFUNCx90Y42uYWtuZmnH4oKLg09SFe956gB1+Mhp9T6fofcnYtmPZoHVo5tChgadiesdwsRZjcqlvyX@vger.kernel.org
X-Received: by 2002:a05:622a:428d:b0:536:252a:dbf8 with SMTP id d75a77b69052e-55d769e9f63mr736902021cf.14.1796187679978;
        Tue, 01 Dec 2026 21:01:19 -0800 (PST)
X-Received: by 2002:a05:622a:428d:b0:536:252a:dbf8 with SMTP id d75a77b69052e-55d769e9f63mr736901691cf.14.1796187679618;
        Tue, 01 Dec 2026 21:01:19 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884b5e9sm329104001cf.18.2026.12.01.21.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:19 -0800 (PST)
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
Subject: Re: [PATCH v3 16/22] ARM: dts: BCM5301X: WZR-1750DHP: specify switch
Date: Tue,  1 Dec 2026 21:01:16 -0800
Message-ID: <20261202050116.4063713-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-17-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-17-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:56 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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
