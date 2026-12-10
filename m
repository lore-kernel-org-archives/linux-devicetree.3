Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920509;
	b=c9ODT9dZHdsGrprLBQGlYIzBFQZqmhhswrjU8Tf0h2oEk0JsTKBGTyVFDBHoAe+H0LLU
	 Mr1uwTm5JifQcvnSMeDBZOf529xGlEd7Qw93rRPzB0CutxGXPjT6maVS7gJ5/YBh23r6E
	 8aQt38kCKCRtoyUyAuu8s5A6L9mBllvyMqaDEvGXgkJkpVq0tD3FsYe8aTSSpiuWDHOhq
	 TQvlraEpntDkyf/2SrNwjklkfcj1C7fmt6GDayomVdJJN974dDFwLd9+NC+Yh1rHLF7/H
	 KxRSMOfy8H2AHePg49vFqznEqockD+awkAVncApbrxharcMfbQypuZgRYy9SI1wLrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
	b=NuJghSD0C4VEAbJ+vEsR/OBzDhJ7/fLl29GT+bqc7gt9VFJYQRNaLUqmVxQlSgaK4ym2
	 0NOm/3OkDOlJ1zC2Twow3EhsDvbSIVqiYnppl7HCSrO0MV8zH0UDutiu5kq2lcH6HAoeB
	 VfIqXdBHfI4/Yj9FJZGvBTY6YsGzU1m5RF/Rb/cUdqfQ/aDNoJe2CBCQTSJuEiDHcv2Wv
	 NQx2ZkUwynY1GkB7BEi+hTxd3Cg9/L3pIOUFthWkCBBLJJh+1NmuPTovcqHc/8CB/2eks
	 3lmDXzwoGV/Q7/+TO15cYhehWCLH+COEQkWbWXQA+ExspAVcQKNNKZkDfl0qy0yHIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN5wmtOr;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA03606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN5wmtOr
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so3398691eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920508; x=1797525308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=FN5wmtOrtd/fbj8iDRM9yEihVIwoOFyiSi0og1AimTCduHqDBreGGCnXiAMMVwd7tO
         sjgu9bIQCotcZ43qNY2r2JMcf+AeTXTaPDp5R9NlCXuRkU//anBO8HiqYPbhOY9KKfXj
         JwUsXb346K77y/SDFzklaffrCoK4VqEOe+bHpv6LyWiH1xa3+81phccTLdUC2bpahQfL
         YXWa9l6TbZpM38CDA2KrOrAy+iAymd25DV+av5FZiy2yru3DGZFHVNhf7/CxFd/P73UB
         snWRa9gLdWtpeFMZdifpW//vylOqjm4zHtQdybyKyHTly3DotmAP4nOfkg22F+gHs+wJ
         3+sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920508; x=1797525308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=RKSNimWawzO0jGlJJoch82DK4XGv1FmPOsPVZCPcet9usI5+/tOTP0ZzpvKAJDPcfg
         eNhhDpN5mvT5RjLqT3JtQOupv7VjZINKB+hH6KbxtnxCu8BN8C+Zj7gwW+VCcpUsYG13
         WXC0RwtWg7Am5RBr/63eE4OKsJlC1NoUAekLOShKUNLGmGrZtJQ6koOHAFO68s7QwD01
         7lDAIdyC0nlIehSK147Pn2YEy6VN4sdfGDMMeGkQhFCjollQ+Ye3TlmtLbJvGuim0RnJ
         6ZWI4EFtCS7SRNlrQ83u1valrH9Pr8Vr8l7zmhSmclccXBBnIM7VWD0LCF1x/lLguM2/
         eQtg==
X-Forwarded-Encrypted: i=1; AL+hErFXn/I9z3uIvNGCFQICrh7EWBcW3rbbORy92nGvDgSJig84hdLGA2cb7QzwBgst6Py3AP8JvTDbNQMJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE/ww70Y6f29CEQVSAMbekHMPDIAS2gG14+X0TglijcmSvZMRJs
	piUc58NMvnfa1VSrn0xaQrOcsuhUIbpToOJsWBvlsyZkoWh6El0L35rGRHw0dfHM
X-Gm-Gg: AZFdTZfaO+gFOwLwGqlxPqnYpQQF3qseJUMPdjxQR+kg0pJHuKaodTVUwmvlBwxm2oq
	G6b0zJmDtFmiacwODLTkB2tCH51CEl4Es03rgttlajM84m2tXXThICNawhYThW1nyfgZdjpmBSP
	GCTGSPdKTFHcSOiYoIQKZsdp9shj1r2vvq2PZ802AITRoO4M0SssxydkK5ADyZ/aHsVOb92gzD7
	mCFCSgorTC/DgLxYEd3IlV/983xM8+RaMj5wjKY/JJVETazUwSf/i1dCJRmqUBkqKiFOA2oKVTO
	cx/SDlD2iIcvFiSn9DW2gkCXNYcLmKEFzU5jycgFtxKi/1ooL10MnhgOBi8poQXeokWMJR0zfbm
	KLcRDQqJyDDSzN2jqA5MiO9UlnJk1nxLECs+ifsgxRTAQciH0ZXn1EOdqkc73yyCBtYn6X2R5WI
	7vb7cbVXCWBk8GftvGmfarcPWZg1Qn6RozTsEvWLcmvVRL9UwMeJj7Nhy6DeUbM4bKVpcEqaNKY
	AAcDZyqqeVSMuNBmvsNmdMIlSo9+sPV4p9O3zjUohC9gzj2dENgQPlf4cUQCRo6ZgotKidi3loq
	ikb443/FYAkDc5jUjpbgFi5aiEKAxLQxMZKgcdrAHZcdzXVTyreqniIav5YKuQf3yjXJiq+CW1E
	=
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr8377410eec.23.1796920507693;
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 16:34:47 +0000
Message-ID: <20261210163450.1573095-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-7-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com>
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

Hi Jun,

On Thursday, 10 December 2026, Jun Yan wrote:
> +	if (manufact_id != SC8886S_MANUFACT_ID)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
> +				     manufact_id, SC8886S_MANUFACT_ID);

A data point from a related part: the YourLand CodeBook, an RK3588
laptop, has a charger at 0x6b that its vendor kernel describes as a
Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
0x01, not 0x03.

With your series on 7.4-rc6 (this patch's id-table lines added by hand,
as our base still has the older table style) and the node switched to
"southchip,sc8886s", the probe stops here:

  bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expected 0x03)

We have been driving it as "ti,bq25703a": it charges, and its charge
voltage register reads 0x21f0 (8688 mV), which decodes the same at
16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
range. Do you know whether the two differ beyond the ID? If they don't,
a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
fallback) would cover this laptop; I can test it.

Thanks,
Weihong
