Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706533;
	b=VH7JvPFDQCL05hTk0+v8Wm2GHGHJl2cDi/2jxWmBgG7j+BJdTf7FxRR6v5GhZV//NyIW
	 5YuhBpEeOrjSO1cBE+1fYujd+emsepmK7K+/S5ZBAciquyRRxc26PtugEvbPQNWP/orA2
	 mS5clso2+xs3moAXz/tPay0nTWyApYm8Cx1IgQfjGnMbri8lSaok95SEYgFn2lDzTUY7X
	 biJWrnR7hDGF0l8MCTg8pS2CUaTcRc0x74tFCDxuGmEsXH1/FjjQFPwTNGnqBh1nyq8Oi
	 HhI78yBINn6SlkEbSUjPyeHMwDXhLSZddjRiaOeaWLiwqUqgVzaJvMbeib3Y8GFZRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
	b=Cn/VGuALjt9dDDDGqnJ8WSa2UVlGuiJ2ALpy3AMsulKSKoeb6N3jmPqmCikE+lOXxlvD
	 uImoeciogXTFFBcm5YGIcDXukYV+ds5RRw6Q64y/XCI/WVV3JNjPTDaNeBoVb8JIAe2yb
	 QAfb+RNAiPs6ByhCM7MVrB3mAdq/0AFz1YgcdEnzA6fG86K0Wxrp/T24kkU4CBqsuDVc2
	 7jtfMA44NwA16NiGeyX+RzB633qyXLFw8KRklO5OmCezh/5BXLXCqrWrZ3llTSm8f+bp8
	 DUGY6B9Dn6UVSg/5NKBAUKM9YmFbG5bwnTFd3yhw4yQlfOXgRKPKu4xIezH888WNStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="suFX/4hu";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D9B606A689
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D9B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suFX/4hu
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f715bcb8fcso47046675ad.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706533; x=1799311333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
        b=suFX/4huKK5UY4GnjvfXh9qi2VsYBmp8tUHHytyQRxvcteyX3JmlxQFnV+s93jdoUa
         jYrJGeebK5d9A8J1q8Nt8XLzcXDo9pHsxYQe2yQNfe3TYo3UcCIU2sv5rXzAxEH8Mt1G
         5cnTzhC9pR0YRdvBXkYCTDLkRm2DHbcVUexWi7OZFnjVMmtWCF5qLqgprEzlq1Zosihd
         8weNdq16+d13k4wW4zBUs+XGU/Rh5B4BODOUJNe+fBKXJuOryeLWjOZJVxMlBE2EF3vz
         9Wuk/wMNTcOLM5/pAk/ahL9Axb9roonmvSZhy8xOolzWzpAaGpnSZFtCSRrIRvMBDqjl
         XGfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706533; x=1799311333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
        b=qoPpAKLKDdofc/EQzE1pBL+WDTSyMVPUdrS63YaZwfQvzmxTez2wvERYWq05Ro/7Vu
         Z9PbkU1756eoIjuwplrm1bpiWwKqBYDt+Gm4iJFnyYIVYvbkHjHxJWjO2PLK+5IiaAH3
         a8OjCP79lvS7p5sanEkLh4iLu3yJOrFbq6dWz4pONeYHdpFN1Npn4wv04pTvGylw2Bgp
         Ok8LSTE4kNRGjhk8YkBX1ohE5M2k7Q1pWC9H+T3Z/rws2X/nGNWykm/8UypgtCoFhsF/
         ZPfffVTuz2GiqugECG1y3PyaIcKSsiyE8JPMLYepw09601bsXLE03JORDjsgFUj0VFMj
         pNGA==
X-Forwarded-Encrypted: i=1; AL+hErHeeEDsJiVVkYCfyNkYJTuKgZWK7bxzi/vk7NdDKqTN4F3HLAFXeLp1eIIMtzWH74qEUDdjX+MhS8Y0@vger.kernel.org
X-Gm-Message-State: AB4q+uEKnE8XlqkX+6tydnvJQ9SX+goS3aqzldQsmnddtpiLoH5JdAdl
	r5LQ/TXC9n5wnjjZL5JniUetRkfZuq3ufTKjfPm1JoIR9mpBHBLh13DA
X-Gm-Gg: AZFdTZdsAYl1NtrwtkMuy+fAZYX+XsUzS4xRrEml810phvlVw6xTk54RU0N8dEz/ouX
	M1UwIORnuBf6wDqsTd9ck+FZJbwBEy38nm9lruvq9AuU3zBlenbCm/G67KIQI9TyZf1R20qel5e
	If5lAfOM9Pp2goOssv52gvh1Qq4wZBr4EMO/ujcanmRagzB/y0lz9w7NhvwhJffwfMuH1cwFHuL
	y2Ss4WLsQ9bdsSRrQYJDrFVKgHHzC945YJN6OJKSLs172N2N/X6HDpTaz8MPDMSD3vAi1hr076Z
	6djL2JpEI7dW8UJfAOhi/P/55b2xblH3PtnKB9wVjBA4BAmllCWIQxFTbu5zBXYLI3wPzSZ6WiD
	mCHkqXz0WGnro8WARdyELdBwBHRttGMIQ2Wzqlefwxl6gG78f9ztKdD7N6e9857pYx0ZONdLPLi
	KFUrehvtrf7GqTEvSKnRvbcaIiCqCW29sfDK8tHgvuOJ+Smx3ZRvuphWhIpwKp0hAs2ud7DvfjT
	P20vGh/UD4JX+TOlEFnvAMhMBdLh7nCIwqFAymOF9wKoQ+jhbg/7X6rtOeYNZO9E4mkRVgFkdKE
	xM3pgRAylY3ePi8GVbrdtxb9jQLyLvO8vHrS/01rwI1Ap2UbnFiD11KQ7RO0+Ab/Dd8=
X-Received: by 2002:a17:902:e80a:b0:2f7:348e:4e14 with SMTP id d9443c01a7336-2f7722e751fmr236675655ad.18.1798706532619;
        Thu, 31 Dec 2026 00:42:12 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:12 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 0/2] soc: renesas: Serialize protected R-Car V4H MFIS writes
Date: Thu, 31 Dec 2026 15:41:53 +0700
Message-Id: <20261231084155.39401-1-levietduc0712@gmail.com>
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

Hi,

On R-Car V4H, Linux and a Cortex-R52 can both ring MFIS doorbells.
Each protected write first selects a target in MFISWACNTR. If the
other core changes that selection between the two stores, the
doorbell write can be lost.

This series proposes a lock index on the MFIS provider. All writers
sharing the authorizer must agree on it. Even releasing another lock
uses the same register, so the bank cannot serve independent lock
clients in this mode.

The first user is a local remoteproc client for AP0 and RT0 on
Sparrow Hawk. Protected mode supports only channel 0 and uses the
sleepable direct mailbox API. Existing device trees keep queued TX
and the generic hardware lock bank. The client and board DT are
outside this series.

If the lock stays busy for 2 ms, TX returns without posting. Once
the request is posted, the driver releases both writer locks before
waiting up to 100 ms for the peer to clear IIR. A timeout at this
stage leaves the request in place.

The RX thread verifies the EIR clear before notifying the client.
A failed clear leaves the interrupt masked. The peer sends one
reply per grant and the client checks its sequence in shared memory.

I would appreciate feedback on three points.

  - Is a provider-local index the right way to describe this lock?
  - Is reading the target back before the separately authorized
    unlock sufficient to order these accesses across cores?
  - Is clearing EIR before notification appropriate for this
    payload-free doorbell protocol?

The base is Jassi Brar's mailbox for-next at 378d1cd62e07. The
revised series passed a RAM-only Sparrow Hawk run with AP0, RT0
and MFIS lock 63. It completed 100 checked RPMsg exchanges, four
PARK retirements including a stalled guest, and reattach. An SW1
cycle restored stock MMC boot. The host MMIO model exercised the
revised error paths. The ARM64 objects and binding check passed.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Thanks,
Duc

Duc Viet Le (2):
  dt-bindings: soc: renesas: Describe the MFIS write protection lock
  soc: renesas: rcar-mfis: Serialize protected V4H doorbells

 .../soc/renesas/renesas,r8a78000-mfis.yaml   |  23 +-
 drivers/soc/renesas/rcar-mfis.c              | 213 ++++++++++++++++-
 2 files changed, 232 insertions(+), 4 deletions(-)

base-commit: 378d1cd62e071d086eec9aa9a0a480d432861fcd
