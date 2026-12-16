Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443195;
	b=wXgpFttLK+R3h1Y6l/NUq9O2VBA3G9PGKXAQIIlqTjyEPVOrDuBByVDqtfxVjYA/ezwY
	 RZKR1lhvR2vWBjcKW6K/0ZtOlHfGpfCVcZec7Lt3hdvfRGlO5x6muoNVfaYhYnNd3Soem
	 CzUJ326+LwE/OEx8tvwMj70Ac0zttLo0SF/t7bw+qYofn3lLpiBNdiFfv/YS8e5IsfH5c
	 Z5Fn0zZ5WzAKV930RERXufN+uARHVqq+XOHQyZFi0D3qrutcJA++NLkU+To0wIG4NGxsP
	 eHGBLN6WDaCLEeJvE8+K0mopvzh9mb0BPTvKRN5Sw+Bck1WA9ay6sqM12F3yGzVYGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Type:Content-Transfer-Encoding;
	bh=PAWlNMl7T8r2bDBv6BDeQg/ZsXLayj5IrTWjguAOvpA=;
	b=OCx1hPuOw1srmoMGpd9sDof0ffYm6nR++dmhSZwWn83/ngaIcocG6lBBh9AEHbvemVOG
	 Hd3/9w0SubjTYOX4QqvIz+dsplAAw2WctOgwlsLGygj4fKIbP7Dxd17bi8qC5vAAqfo4s
	 DAIhKwHAbNWwbSk24+Y2x3Jbde/RMpjMwGbhldIbZ+d0Xa11lhiFPK4Ayd1dYRMkgV95w
	 OYtLscx01clOzNGBm//r+cvQoULOVpmqTFCFtt145zii89tXcVyUwXoV7JtDDAFcax15a
	 QGRmOtPpM4EzCSbaQhdD08wA/Xq/uBZeimR0F9bKGsUD5PsZrgs8l3/BdN5ASvna2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rivian.com;
	spf=pass smtp.mailfrom=rivian.com;
	dkim=pass header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=ojowZIxD;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25627606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25627606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rivian.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rivian.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=ojowZIxD
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f07a960666so16156015ad.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rivian.com; s=google; t=1797443194; x=1798047994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:message-id:date:references
         :in-reply-to:cc:to:from:subject:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAWlNMl7T8r2bDBv6BDeQg/ZsXLayj5IrTWjguAOvpA=;
        b=ojowZIxDjR+JJR2YTrmRyFfdIAmCj4zhTx5i5GmSmlfLNjx+fP4U0SFxz6LJdvm6wa
         /7pOmGVrkabpLYW5JZ0RnBTSwbnjlSRq41h7K4ZFCRBa9tilRm/QIU2/OxZnOzgTtvMm
         eXKugODUEP88Hyxk1hePVFC2oX8B/J6UcKkwrQO/hdAK/ksZMLzSsQFmUOkUGls7nZWy
         29g17sMKPfyIOt6bheJYSx7Auh2rkJhDSCIVilJYsWxZ9GAYaHkhDDOT8nmP+QsINUp3
         Znmgyt/Auz9suUSNXC6dz5RHENr3UVC6KG/RR0OTgluzqAp7pz56XBhUOI4j27ZTeELs
         q4ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443194; x=1798047994;
        h=content-transfer-encoding:content-type:message-id:date:references
         :in-reply-to:cc:to:from:subject:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAWlNMl7T8r2bDBv6BDeQg/ZsXLayj5IrTWjguAOvpA=;
        b=eGgVDDDBy/j76Ybek2Zy5ItR8dN2DnihGGdXdlnoxEEIFvtFQQjFmZtt0IICCR/yLJ
         Kv+UJC4sy8CaOklB0cdw9pjBOjPmoWRYe3uYEQUJZk8n0XE0VaKqhgc4UYXJfmBh9c8w
         iB4ovh2HlUF5GS0IOn+Wjpt0t7mdChYWQNH9hoXg3vpLq+b2w2/lXOYM0t6Ih0ifKujx
         0LRNf61cTguJOzYgQyqWYBOYw3m1Fg6EdRMXxec3AFkCj2o9hicX4KxDIEy7U+dRwshT
         IG6NsqLhwQ526p1+uAdCynSv72lwAYvvV51CdFVULUIshq5/SFW+e0Gtx0eJzythEhDP
         748Q==
X-Forwarded-Encrypted: i=1; AL+hErFLnMyRV6pmZZ/tHyn6BKCAFPuE40Mlg0HnEiO4KeGk1hALKjwnmRkHZgm8fahCKsy6Vd20bexR946E@vger.kernel.org
X-Gm-Message-State: AB4q+uHMGET/HMUO7FgIofi/WhkOUdu/gWH0ig5iy1SkZS9Jr9mIr4O2
	VWTnvFx1Z80dUTS8NaH/Hpi1vozV6bFHoZ5C1iXqK4ii1T1tmSevb11Blw836grRV/FvlXj7Hde
	0i6ZuyijCY9hLq1hj77BthcSkKE5uXP1DeTipkbhj0JfhAjTkrGUJxzk3
X-Gm-Gg: AZFdTZfIKfoZnA9pag34GKU6AZEWljP0CXJcQlOrdM+1BieuyCVS1NoN6VhOvxCSHkV
	keHDvDoGRWPE3LRblBL4ZhewaxpsNiB2OOT8jRd8xiGjY89C7yGyAtln4/KTo/esOLh/uFAQUxC
	KojK61HUI2oLljIob9J3uDwqKBFapaEjvTi2msTkRS3hUuTMbzYtJSVHNg4AaRmeQgcNpW0HQKZ
	lQV+qjVAWrtw5V3FtTcnsmmkocwiBkKV4BEfUIwJwKptfviez8HgIomqO/D7twm04fpYzXn/sCB
	z9ZHUwa2MqqZ9DUA5bwoMx8K10HlddzWuQTwYBjsRxQSNyODEwXnQsKPuzDHHnJoszJcfeS7NgU
	fSSJJycNYlzMGe5jyhuPV5DRUlUE8PsCkkiOl1bL7y2AytPyksSqWXgKtNQ0Y8EDaMN05GpgvK9
	gmUk4qeKMx9xQ/eFbB/akC6qt7RrnUGrU/3HvG4zR3U3LIyb9m2t6gvFosoWF10Mo1kHA1aRZOC
	VasqpyTHrwjirbgGDftOSN9hzLEBmNi8fMfKucWCgBmDKWkb1iaZCmhVuGf1nCMN2qJw0Trfk3O
	n2PCR6qOZcaoLmBvGRglGJ8qUg5llhid2/qrpyCfGisMlEKgitSYEXmNWCsN3gkTslrcY3YReVI
	L0+zefNnLfcMyB8m9cVYMFH5eDLiFWCY4jj2xbhumJ3DEuZuyPSVmwoK47ELoIaAjZWF8oyGahm
	4FxA==
X-Received: by 2002:a17:902:dacb:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f52129f84fmr31656775ad.61.1797443194255;
        Wed, 16 Dec 2026 09:46:34 -0800 (PST)
Received: from ip-10-198-159-19.us-west-2.compute.internal (ec2-44-232-128-107.us-west-2.compute.amazonaws.com. [44.232.128.107])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm51971495ad.36.2026.12.16.09.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:46:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add
 snps,axi-dma-2.03a
From: Roland Dreier <rolanddreier@rivian.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Baineng Shou <shoubaineng@gmail.com>, vkoul@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, Eugeniy.Paltsev@synopsys.com, 
 Frank.Li@kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261214-durable-toucanet-of-masquerade-4fc345@quoll>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
 <20261210065513.429109-2-shoubaineng@gmail.com>
 <20261214-durable-toucanet-of-masquerade-4fc345@quoll>
Date: Wed, 16 Dec 2026 17:46:31 +0000
Message-Id: <179744319136.1414552.517727044591802108.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443191; l=1807;
 i=rolanddreier@rivian.com; s=20260814; h=from:subject:message-id;
 bh=f8h0KgZtWDxs69P56qMp+1oByswsN1b8MkaAi2TgrsI=;
 b=vavPTvQ5cqniaZmxGK3ab8w40Cm3cvQRyyo9juJ9FTdcCyGxPdQQjMF1J6GmKxx3zX5bz3iEA
 Py2gNDs2jBYCZUdf/7r4CVtTBc+lDqGpiwq8H+bPUgCr7ZKzE8c7ToW
X-Developer-Key: i=rolanddreier@rivian.com; a=ed25519;
 pk=C7SBXsDIlarq7BpINqyDL67XV/AGNqNt09NCCpFcExk=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 2026-12-14 11:29 +0100, Krzysztof Kozlowski wrote:
> On Thu, Dec 10, 2026 at 02:55:12PM +0800, Baineng Shou wrote:
> > Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
> > the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.
>=20
> I think more of non-soc implementations are discouraged. You kind of
> received already feedback that a specific compatible is expected.

We have another SoC using DW_axi_dmac where this would help, but just
increasing SRC_OSR_LMT and DST_OSR_LMT alone isn't enough. In our case
the IP was synthesized with unique AXI IDs enabled, so we need to
increase RD_UID and WR_UID too.

Does X5 have unique IDs enabled in its engine?

Definitely interested in getting this work into the kernel - we saw
these big improvements (MB/sec) increasing read/write limits (both OSR
and UID) and doing single-channel 4MB memcpy:

                                1/1     4/1     1/8     4/8
    Local DRAM to local DRAM   1826    2084    1826    5164
    PCIe host to local DRAM     850    2118     849    3157
    Local DRAM to PCIe host    1836    2022    1848    5866

(just changing SRC_OSR without RD_UID, or vice versa did not move perf
for us, because we need both outstanding reads and UID slots)

What do you think of adding SoC-specific match data, maybe something like

    struct dw_axi_dma_soc_data {
            unsigned long flags;
            u8 max_outstanding_reads;
            u8 max_outstanding_writes;
    };

so we could set appropriate limits plus add a flag for whether or not
UID is needed for each SoC, although I think maybe the UID fields are
ignored if the IP is synthesized without unique ID support?

Happy to prepare a patch for V5 with this if that's useful.

Thanks!
  Roland


--=20
*CONFIDENTIALITY NOTE:*=C2=A0This electronic message (including any attachm=
ents)=20
may contain information that is privileged, confidential, and proprietary.=
=20
If you are not the intended recipient, you are hereby notified that any=20
disclosure, copying, distribution, or use of the information contained=20
herein (including any reliance thereon) is strictly prohibited. If you=20
received this electronic message in error, please immediately reply to the=
=20
sender that you have received this communication and destroy the material=
=20
in its entirety, whether in electronic or hard copy format. Although Rivian=
=20
has taken reasonable precautions to ensure no viruses are present in this=
=20
email, Rivian accepts no responsibility for any loss or damage arising from=
=20
the use of this email or attachments.
