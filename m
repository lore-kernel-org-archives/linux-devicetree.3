Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784346;
	b=13Au/GE3olMCWM7dbs4q366AYl5znYTYQY6ArLJcbPowOCBpv5p6sbrPPauw259BjH7k
	 4VtySvA8e14eSFU0A1ZDxdTNwtGfcIbibhsxBfqCymMVnZTY4UY2NV32fsl91u3M6MQ/I
	 8u+d6tGXlpfArxf8rxS+njTjLrNJCxUzCU/nksBpKEI6u6CTPuWVswqFaC6X4TeCWw3NK
	 fwHuaiC5dXD5eJVXdnWXcpnfHvG9oBpfmrRI5OkcpgSuuesS+CE5Q/iHeXyJY54G/VHLP
	 spjZPfLx9oiywOSmW/OYD/UBpq7oTa3Jj6lkiFZgATls+Kjr7fzBzCeoPDHwCsgzKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
	b=FZ6IT8nGQ6I4z/HS5CcO8X6mT4bA939z1rQ31w6hzUMYB9MxwB1w8dUWDpf5mHiQjIjl
	 fVcFm53ALvaMc0OKg9hNAXLWAxllmh+jHcaWvrthfLLEPxRTSkMEaQir+fGk1abzD08oe
	 DP/AliNv0gNeOvgvmDLr4fmcfkZjYrCyn05CJyeHVE85UCgxXKLA6P/HB0ukUFAcahhiB
	 rE0gO0dQA8CJQoT7GVQQyS/v60wkAVuAlEv5/6xYXCD4fuff9ySwjCDK0Q0mwRWk921EL
	 lNkKCQjanJw4NnyxYCn7E0YbD6Zb2xANGywb+oE/SVvXOhjIOSj0ZuXij+FF+tUYXLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MwO2T/j+";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6593D606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6593D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwO2T/j+
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so3982855ad.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 18:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784346; x=1797389146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
        b=MwO2T/j+PIlf//uGDyqYdfWFajFx3Akbv/aOFZ6hG1GlqVi/Opw3ROnddq/UP9/7Ny
         S2dyA8UTzLXZE4g0RPr71GExL96hWGwKQSrn+qtwmOEZX4Agg4zw1LzYrQX5DaKr7960
         astVLJ4rMkDwX6moNJ1EosM9S3AQjpYuilH0e5WWIKZoDMAdAb2U93eBv1M94CXby4hL
         zxYYmNJvbBGuLELe1nYpqXFc7wBPGfqxDugek3UqCP5MeLAWE46QumeEPD/83hma2YKx
         RWyp/ufjj0DFa8LPjXman60tjYVrGcx1icyn2mAwS4xbzkdBG8HO2R6lnl+mOk5AtVD+
         QYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784346; x=1797389146;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
        b=ycmE83xxbos59bGCRT05CsYQHJOyiwuWOQJEJoeC8Zp0M/ZHyqhiwcm+CvO1qW/U3G
         5UyjZQjCeSYyXPqXU1rUcIsLcE96js0DjVsx7zx1UdIzHiK72X37TQsNsR7iBjJr0fZ6
         QX8dcxYM4RLsWQkNZIMRXWveOLBn3m3mclBdeIdHVaRroJqMNHvsLPtCUAv+glHxj9kv
         wLv74gSEViRSZwro7TRHc4JVEyPTcbQD+S5xi+hqkJEGlpfcNbRqI6B8lmnLQVEpTPX7
         258SEmNwsSphGbKv2X6rubir2E6eY21VJP/uGRabY4Xrmqmi1tGtN7XiOPj9ArvDF08j
         ZCIQ==
X-Forwarded-Encrypted: i=1; AL+hErHtrxXjV7Bz81lEPgoGHngJIwlT/uOLFJ3gLoSRmwCc3KlLI7YRjGTJHzOKHcIl9eLxJzMeo0iTeOde@vger.kernel.org
X-Gm-Message-State: AB4q+uH2e3HscXuOfe9ONdnwmwUEh9i0bjQS9qY236czWbsxGy8YVjIY
	JcO+vhNFK1Lr4nylRFoa0EKfo3Zj/aIcAt8coDN0GEVWTXRRIBkxoWcK
X-Gm-Gg: AZFdTZcn0U8x9//bDppee2LWN6dvNypulXLJ+JvoapHcO1HyVEn11KNRJg/lVIZwbSY
	LSAxdkE4zB0rYmRnIeQQEB5XuHG+3aQS2FykLGOJdwWAmdfu9uWLEB5rytLiD7yCkxQDxbnHEvA
	/S0+uvpLzXpfiPdYfnmRJOhVhOjwZLZC3+j8gSu8sRcKoKDKrRv/B8+9SnipV00TKvbvIajPrgu
	luGoajN25IDnUEhUS2ljbHJz9gp+xoBhkfgHtxRUNDXgShglf9C9475BEQh8nH9bE+09N8Jrytw
	zeSBRhXAqR+r2GTY65JY9jVtZCA4EA4fI7M/MuqGFBCyZASwCoy8/YD0SQwHeH6/tWP4F3GGmm7
	h8k0yi5w9I9yE5EoIpq1fumWmV6yym8LFvOlWxkv6Q8DKAHIporgPke4VIHia6YV77G9dNyjdOl
	yYIpoHOk4S0prwGgI5ep/hqG0Rb4+4cks8t7hnoMEAvvpr+O6iW9I76V0Q9aNLbjIguAkSTXYEE
	k+PNouYNKIkMhNJYyWX+1OipLlYbxfvn4lGZbaE61g54XFGyTS+VtwdkdNOWbKs+5odfsEf0H3h
	KyRoh4KInUHA36PhBC6TlgiYrHYnC9kp8f3bdYvPYB9p7wnsorNPL+C54B8=
X-Received: by 2002:a17:903:4b07:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f42c42f4ffmr12176625ad.9.1796784345638;
        Tue, 08 Dec 2026 18:45:45 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:45 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v2 0/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Wed,  9 Dec 2026 10:45:33 +0800
Message-Id: <20261209024535.1817372-1-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series lets the memory-to-memory path of the DW AXI DMAC use a
configurable outstanding-request limit instead of the reset default of
one, which measurably improves memcpy throughput:

  X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
    outstanding=1: 1175.693 MB/s
    outstanding=8: 2960.436 MB/s (+151.8%)

Changes in v2:
- Split the binding into its own patch.
- Extend the binding commit message with the integration rationale
  below.

On Frank's question about fixing the value per compatible string: the
generic "snps,axi-dma-1.01a" compatible is shared by several SoCs whose
integrations differ (the DMAX_MSTIF(i)_OSR_LMT delivery option, plus the
interconnect and DRAM controller behind the manager ports), so the safe
and optimal limit varies between instances of the same compatible and
cannot be pinned to a compatible string. This matches the existing
snps,axi-max-burst-len property, which is the same class of integration
parameter already described by this document.

Baineng Shou (2):
  dt-bindings: dma: snps,dw-axi-dmac: add
    snps,axi-max-outstanding-requests
  dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT

 .../bindings/dma/snps,dw-axi-dmac.yaml           | 11 +++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c   | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h            |  5 +++++
 3 files changed, 32 insertions(+)

-- 
2.34.1

