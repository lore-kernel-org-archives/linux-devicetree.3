Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955789;
	b=ojShO0QmRORcqJ21v5DrCqn5FVn7vheAWEjZ76bAdF+nXCRTpRgvwl4zHLIgfZ7MUidK
	 sVAUz+KajjAFXh8D3PQ74tvBlRQ7A0PPSuOfWGcR2rFn9iOEKfuTflL/eWdMeFd5tpjvN
	 F09tMP6kLyoOkiAvHdFtbp5SoNJsixH4ZnxFNLIVEdbBei2WG4zVWUZvUEcnC9GrMtvEz
	 Eoc4Wb2TgJ/ii4HGylvtBH9IWwQ0slXjCbLAHzjQBLYVfQQdZVwKrHfSe+Ph2vqHjXcx1
	 zqrdg2/jSRJO2Z719Bib+P9Tdj3XRgCkfupwFGCsBYqGYR/ANRXAT6fgEThI+abJLEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
	b=GRE19Xo+Ue9sBmjrIRQVHiUzaVZfdkEsdM+yNsdukjiGB+nFTQrtlu38+M/yqh0nTNCh
	 w175gGlS6m7ScX1xwbapsRoqNDWDcVj5WGFNVKSQKTxbU4bCtZspIx/uFiJR7pLyCBqGf
	 IcWcV7OegpoHJ8/hMAkARxeze1JfGZk+hQtGWltBCYBiayjYYEpX8ttF9TN39IHIhgq+5
	 d18WKNNP6c/ij6gXmh32/Sj60Ce6KHoJi8LHtEjYcuZaltkNxniFIPWCAn9d4a9T5Gdvk
	 6nRZg7/PNdGypPqvMdAT3hiBEdVwrJ10rrWyD6dDff/cKcdArmWSDEj1WmsHAWFz4ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VH4kHn/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE322606A684
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE322606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VH4kHn/e
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso246597eaf.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955788; cv=none;
        d=google.com; s=arc-20260327;
        b=KCHVafrK1CLosbcPrx7LuZ44wMy7fLBEPJTm41W+gUFfH3lR5Jt1BxdZYmejiwff+N
         O5zxlhrVNtTNKX0VwMBIMX59ac53WRveYGqCush/79mmpwZ73jgYSN2A5FvNSNQ3MlUQ
         qySd9aIi683yBv0VVJ7r45cBcutogqGU72KFu0aPtpLrLmxJCdf/T4YmsjDXu55HT8bA
         1rGXuyNl8izYQh5ydkh3AlaMWI3SV4I30oWKRJVYgRFohNG5BBVKAC33hvFRPRSa4+FB
         zJ93LxFbdmIZf/H8t77BB9vAzOQMUUzmOXHNkXyh2vcvcj5gWvdG2Xv3z8ATHDasXzOc
         ETdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        fh=68NPdICdkyOaj7KzysD95QdZjNASxlhXnAmGjHYmVyg=;
        b=q1R1SjaAXpei3RQw3Gcx+DSRk0EmfxO4lsCX/PHDaYOW+Ay+PmKXz5bo7Yi2Enwkbg
         kLqS6bM25HaJUfzwgqeZPR6HUmhvirkdLXXY6OeDXUhiktf8xvpBsLa0ckFn4aJz1ILH
         UZw57mcvoJHQlglKS84fgReOWPRW8wFJYzokGoQ3LTx7uqINCm4uK95wgwlTKURQVFvy
         KDhS6/eG4j82L8CBfNIbg/HgvPvbHfiaeBJqYFFObNAlXLsUBWfwVk134hxv85S3/OCR
         PAsUzW1Vauhi+YLFoGvtqUL7s4zl5sF00pfFHlXi1uxsX8omluMt7B1VeDCvSO6X/I/H
         TVKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955788; x=1798560588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=VH4kHn/exWryd0dCh/iMghGHMShcWDtiZDHbTdOAZ3tT1A5nj4QuScKSCknTG9pP32
         tRACO+iSnbxkWfK72UGqn6GxalBqFtSoh3FT6AE/30disksIrqgg0Mhk90rAMZJJKyVy
         KETBiqW/Y4zNUFneEcFHuHqn8514L9Wjz4a10TcUqRcH5ogEzoIIi6S4w+ELosRKiIrQ
         jFg0KVEMe3fkz8PHvlL6j4MWZtXeJ765GGUWNZVtCLNQr0KoHDLj+bLS9R2+LYT7r9Jy
         /Z1ojWnvmkQcaRweeYOrCfaRWEHxw/QLybE3uVMMQ3FH68ViCeImi7vPTvBedKZ/hI27
         ijvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955788; x=1798560588;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=hLVzSaFXa2Pum9kYKqTpyB6KFUOfDTi+lIHoC7q3d6ZrOM1xzeaum64ElUUjW1ZhMU
         FtiJpX4MqgUdDL3WQ2FwLsHFKLHerMbomW1jUIXaUD+GL2+ltIJO4MXIWs2BLLjkhuS8
         jtu25Z6o/7ZoV1OD2GnH54d+e+JT6F5V3lOCp97jv0v1D2CD0BY1YeKxuRoPUseF63z0
         ziqudjxte8nmQJpcRrTURR5vjeSObsvbudRGsaN67N8dBgbirksqqAgFPOZ3q4h+THMl
         OLRjkqH7R1CTItq3ysKTGyIyMRado3eo4Ip0eXS0e5eBvPVw+7ausbN9oIeE0f9ThRJl
         9AeQ==
X-Forwarded-Encrypted: i=1; AL+hErEiTWyMKOeM3T2FeQfadrRjmoaAfizIcr8XOIs+2YuBx0+Lw3Z+RqgjaCkoU3S9ngPibTcmTZJEhMPi@vger.kernel.org
X-Gm-Message-State: AB4q+uHP1h7e4MbwNhoCjlwmY89wy9ruKXATTRAznr+Ji4pxxIdSqjLN
	Jcd4BVbw0d+96Xo2FGmVbrnnlf3p6OvN7BIqQMoGdgWTOHDI4HbtOiN4e+4cfrav+c8nyy8ONcU
	Otw4/cuITWn/hdsXCjNUC//9g2gxCzzU=
X-Gm-Gg: AZFdTZdpJZfuBUSXMADLKCrr4We9EQOqSSKeuBxrNuHRk09db3TkjU4lxu+ZsBNgskd
	jNgqtij8rhaT9EVVrGMHrqjm5OL8oCD7eV6FV8W3kpW7b3wq/NFtmlzXaFyCc+C/SYlrzS9giEV
	beNkfZdEx/MUZ79juQU8uUtV+2Dylsv9IPIn4T2yvGJRPfuH6DFXE2gyNJUWucfEHeZMdgetl7K
	xierryZ3/Mz0aClyFekxXNboI6zI3fPfVl0cH/IEIGzhjlr4r/ObCVKaclpjgEOppMAC13a22Nr
	wIial8eRD8KuEgjSh7OvaE3BkZMQIZRsh1dvJIcMiTuGZV+NSE7agvO0IOUfybeyyWB4rrVflTn
	phrZ+3qPPBo2Tln6wywMSBeXSTMcvfV2XCoIoNFAF+ev2tFMFM3ZdajhV
X-Received: by 2002:a05:6820:2916:b0:71b:b200:2697 with SMTP id
 006d021491bc7-73ac49a28ebmr1875102eaf.24.1797955787254; Tue, 22 Dec 2026
 08:09:47 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:45 -0800
In-Reply-To: <20261221-passionate-gifted-beluga-4eeac0@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com> <20261221-passionate-gifted-beluga-4eeac0@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:45 -0800
X-Gm-Features: Aa3M54rD2SEO9EMWVMD5ZIw_xSOvFTMnUil5N9ojiehIIZlypP4Z_8A2ujzWdlI
Message-ID: <CANiBRxcKrZ0qFSCTeJdinhi5MvExDLMHxkrRSVuhEiZ3h60Myg@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should explain WHY. I think none of the existing drivers did that
> way...

On S2MPB02, both bucks and BB1 (B1CTRL1, B2CTRL1 and BB1CTRL1) use a
two-bit enable field in bits [7:6]. A nonzero value can select
external control by PWREN. Disabling the regulator clears both bits,
so reading the field at the next enable would lose that selection.
The generic enable operation with both mask bits set would force the
rail on, even when PWREN is deasserted during sleep.

That's why I save the initial nonzero setting and restore it on
enable. If the field is zero at probe, there is no previous selection
to restore, so that case uses the software-on value. One known
limitation is that unbinding and re-probing after disabling a rail
loses the cached boot mode and falls back to software-on. This is
based on the register programming model; I haven't verified the sleep
transition on hardware yet.

Best regards,
Jiang Tianyou
