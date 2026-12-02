Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187667;
	b=ez8OuumbdM4z+QuXE8WehufNHgshEk7IOaYt/iJf0foxPIkm2nMWFv+KZTDUdvx2kBqk
	 yxDSwWihgqgvggOthFB3MjWuHfvWizjKna2jDEgamwtGIXpyDXHOX5LDksYPf/fbCawTq
	 iQjO4MnHviBs31bmitM+JFj9BiIUdYGcqaAyvQ25khXdXRogGDhQ1XkFW0wX+mo7Ol4rH
	 LOn17l6LFxgziwbXrOT/difcSQ2bNmOLcZtMgRZ/wnfcvK9baAAeoi1+J9eDZiVK9QVJb
	 RnqrSTn/ifM+71kKq/oDt0+jjaS1C3gRIoksoVzKpUmTc//R8stJH2A8MJXLnpvyebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187667;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rpp4QcD2Hmr7Ng4vvd+1djUmevhzwb1X1+/SPihul0M=;
	b=eCiu73l58vlb9pYusAZOLr4PGnnH+zL+LfnXunAHtznUuitxOiezSIwTMZRURpxWC8Iz
	 XxrzObvmnV6glqVhjGbC6Fpkkg9F1kpBIlJizTxM0SA8C9frkdjcXjse9FLZzsJvbanc0
	 +bbRomgfx1VFtr8V4TgRySgRY5KthlyONMJ7/zVkgMt4cZeYeYhIlQIgcSi29ZBMNxXeZ
	 BzLUaNIuYMxZqdrfbUQYumV3tioasiGqmlHjC4cPR1fGUnikOa//CXVTWxsTqqRBExC7t
	 mhHkOCyTcbX820k5fxmcEceWt+GLhJxV5lx1qgtt9u/GkvYcBuO95c7xJnL8nvm1FmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aSZPqcna;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C18606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C18606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aSZPqcna
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so3346212a12.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187666; x=1796792466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rpp4QcD2Hmr7Ng4vvd+1djUmevhzwb1X1+/SPihul0M=;
        b=Pr/cKy+gZHGFg0cbFpp3foaP6thaFXlN63mXVO6WL8MuvJex16qI4H5WMfFlGLiqxR
         pJbrB3x8DUYu10tZlkAPy/+ZRJECJs/JjJfOcctjtsmRYvgnVk3jkYomlyET0V5e8WfN
         C1bsrs6DRY1nHmmQ0r8riifAsCGUWneD1U6oGUXV8youpicDCHFn6btvmI19IP3DsG3L
         hV7LLzC5CUSsWWGVo5jOsM84xKgY5N64+eMBNVsJYO1taXGb3w0lEeglo+M0vvTwUUu+
         Mz9ty+odqdHhICXu1KAhtApEz/7JdAQz9fU1Mh1cexEYqerqjTkDCn2JVYkhxjngD93O
         sMLQ==
X-Forwarded-Encrypted: i=1; AL+hErHGhKHfvW539Ck452iJEUgMKlFPfXme2W5siuwqBpLRJE8K3eJQCODjypXcUfOG9DhnXHiod0LwymUV@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lbk7QBTwUD7QC+Wq3qzfUY7jLZLt0F1o4qJpZuPeSBZkHi+hQ
	G/biJAwyVc+soTOva4BTXt0FRV5fcVS5orh1QKXRWLUpiyUsD8kF9PH6WcKWvtTIhlxGc0BRBDg
	FZZUQvxT658xjwcNH/YBV2vdSGIX7T90Qhl8UPc2ZPc/rqSaHAOMtnK2KSSorgbKW/sx4ZFIJtM
	elrRFq/vLIY7IeETZ9/7WD6bttmJsmox7hrLFZMfL1GRQXeJ/u4tVnZfVSMQdgnuYHRn2+q9mox
	ydn6D1Zb6dVOiYCaZABJQ==
X-Gm-Gg: AZFdTZcZOHD/uFxnKM8HrzQK/Enxihw1mFiUasAHH/sAcR48GdU2BWqPPt6pYBC2bjp
	vtY8Hoo2kmTejXdhtyoP/+DvW9TD8fmGxbJPQma0um0T5f+/K8K+NM1r5OaV5qKNW0l5PTE7fuE
	lpkoCiFTVwz/P0HqkjPGU9TzTL+weJOVERsL+pii3nrdAmxpUrdEtQj3bnPEV9ggUDIy+6CLELn
	AnnUtvGKbRFRMV91X96d3RbtXrcOF3zxiz2+0151kPZg6JdaSFGDc3WJH2kYlLm4frZm4L/9MeX
	mfMcx21WuTaUD2i1LB/tHKjYvCGKyGzwe6GKvb/uC1nEu/Z3NuPrn/SHyQ5q9WeW55dZ5f4zYRd
	+C1S7pAxEIRpBWud9A5XD2wew/qUWSECHUCm+udjiu/dh3aqbdaCDByQhzh4TgLIYqprRjwA5OP
	5wH+DLqzClIBofW2Sqp3gwfNRNAAd1ZJ+Rx8IEhZOP
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b4f983e5f7mr16921669a91.5.1796187666200;
        Tue, 01 Dec 2026 21:01:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b411775fa6sm26175341a91.1.2026.12.01.21.01.05
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92125693bc6so247748366d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187665; x=1796792465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpp4QcD2Hmr7Ng4vvd+1djUmevhzwb1X1+/SPihul0M=;
        b=aSZPqcnapDpLUrI30o8h/ZN91jSqed44RlED+rwSohqko898sayYVzhzt/LE1BgD6G
         fRe1dbbvJKCeiQXoubdjCXB1wnMjm2ddxAvycl8D7YqHEwrre4vlUz52YHxIBeES/Q68
         RFDjp8g4SLOzHpHv6uCq91IDfY5KQj0zap/TM=
X-Forwarded-Encrypted: i=1; AL+hErGaWnNjMuFBk2eEBtUqMZf/+b1xQZpNQ30PoekKveG+B7xe6ZhTE4bpgXIzHPWqavFAGRECOXzA/jCE@vger.kernel.org
X-Received: by 2002:a05:6214:e8b:b0:91e:883b:cb2c with SMTP id 6a1803df08f44-92134bafe37mr711451066d6.26.1796187664714;
        Tue, 01 Dec 2026 21:01:04 -0800 (PST)
X-Received: by 2002:a05:6214:e8b:b0:91e:883b:cb2c with SMTP id 6a1803df08f44-92134bafe37mr711450696d6.26.1796187664312;
        Tue, 01 Dec 2026 21:01:04 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm338198156d6.0.2026.12.01.21.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:03 -0800 (PST)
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
Subject: Re: [PATCH v3 12/22] ARM: dts: BCM5301X: EA6500 v2: specify switch
Date: Tue,  1 Dec 2026 21:01:01 -0800
Message-ID: <20261202050101.4063322-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-13-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-13-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:52 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set the WAN MAC address from nvram, which is offset by 1.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
