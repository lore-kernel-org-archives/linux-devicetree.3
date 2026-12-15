Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340956;
	b=kNuNMwRMsLp913n2xjnAqhS3vdIkMr5xN7QHiPbtrHbJ39sATN5Ati4BXjXTsZGD/kIF
	 D4HXBm/gr5nhPxUUREcXqLgG0qyEa7BCjhYYVXWwhZ+6hS7keSF9Pl2lSOeE4Kb9nzkgn
	 fT4DvuEKwP66snezEiWIj7earK/Sq3Fk4QvB1K9SXr3dUXEorhEwtfvLbrqdVcbDDgwMe
	 BzymGAWMFmVa8tVb4yvcZ3uf8xmaIw9LdfgWQjseYDjKL7Az9rcJU3w7cXUc1KmbC8Z2a
	 Z45OreuuEflG51RcG476uqMJFUn5XsWxMRODyaxwPsZJa/IopQTNX/RotqMxa4QlNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
	b=uEr9IBIlEE4rzgoOS5dVrQn6Bcq/CU/3eqDnFQiVupoDiJeLmG1k10O/j09wN1cQBHTl
	 3O1ewKVDsDNM5KE9H19zSsuHZ2O1C94g6wufA53DE+Y11kOKK0UnCPU+xKfLC1xVD/8pG
	 335yKy98HRHyHfMpGJ/kG4bScCIx4/fsadgogdtBTHcnpGuV4Yy/mzWf2seQ2brG0kqzm
	 LDb/x2V2RgfzEXRVqfF2cnU1VTd/27B1ja8zLdmX+KkKiZegvqP1lkinSo+Ueo5Ei+vBy
	 bnDYNBOfno6wgSJf1ljlfRBNdoshaKnAXA1ncN/slHquaB/CtqeCWnmL3+GJEJtTb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l8rodQUp;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270E5606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l8rodQUp
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso464689a12.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340955; x=1797945755; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
        b=l8rodQUpK+60INguI3OX6nehpAByIpMqr2Kcm4wOwdSp96eZel49anMt8lQLT+s7Dk
         j7esC1AJk6eLPPFi8M/QObR3eXXJnMg68pPt+M3XtYXkHhyvFCxexDVTN7e86LKxG1Ti
         ywTJFV1RnW3rgqF+KQqJ4gPDdS/hFz89NOjOP6ueGhIXesR/W0znrRWR9Nw0S+D8nUoH
         3LUXlfgSCwvsGiB1VI/G0NnIHB3n0O6memqUzjU4JWL+yBMH4xftUkJ7cFqBDkUkUON2
         fFNloox2YzS7HxxXJWTXTrTflm8DmK1DQ7czLqfJFCyy2a1Gdwa2GoY37yMXubt8jG94
         QhPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340955; x=1797945755;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
        b=mQGNiNxgATkjE9aapKveWdA9NmEEvvw+D5n8EUFEeHx4zYycUXxHPH21crb1uJ6oyn
         ypNLEGsRhCCY4MQC61tfOu/k1eHZJgg30jI5dHrYchpOGhWrarsImCUp/dPKerkYpSp2
         rJSezU0tRoxO3HLbb9c+NfvKqJYC4UgCWJupdsa2q3mAKHmCAO0enrtNF7+jectqY6Hs
         a8plNp8fVq/3J6U9n9B+W7yEA2TfHnhW55X9G5/Uj5yEVT2zpaoVmcrr5YoNtvFPJ4ba
         XW0ImcdR7k9n8RBvyJScDV9c2O1CokyEofEjVoMqcl15tQiXTOw6pAaY6WYSIgF3+B0A
         FkPA==
X-Forwarded-Encrypted: i=1; AL+hErEM/CwD1Rf69GoQwdpbgCAx/he1wO+sXwzR8pHXnILBqCZH76AVv2ktOGZnTnb8YmeYTzoh/ynfACxh@vger.kernel.org
X-Gm-Message-State: AB4q+uH06a1OphgONiaktKrBYOAmcayzLpFpB/yo4DCBkT9YdQcFoDaz
	hURENzqUvCsPRetwP28y8zkhyiSJL04MpTv4s3G4npIGL/KaJge7O2MrBfk6xUvfw2ZyjiAd9Q+
	mgThcT0GXJgyEx+hhdHM8hg==
X-Received: from pgvc25.prod.google.com ([2002:a65:6199:0:b0:ce1:cd5c:2b87])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:4309:b0:3e2:28f0:b360 with SMTP id adf61e73a8af0-426df0d17f9mr1809441637.0.1797340955116;
 Tue, 15 Dec 2026 05:22:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:30 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-1-ericchancf@google.com>
Subject: [PATCH v2 0/3] coresight: tmc: Add Embedded Trace Streamer (ETS) support
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds support for the Embedded Trace Streamer (ETS)
configuration of the Arm CoreSight Trace Memory Controller (TMC,
DEVID[7:6] = 0b11).

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (such as a USB trace bridge).

- Patch 1 documents the ETS configuration in the existing
  arm,coresight-tmc DT binding (no schema change).
- Patch 2 extracts the common TMC sink enable sequence (TMC_FFCR,
  TMC_TRG, tmc_enable_hw()) into tmc_enable_hw_sink() in
  coresight-tmc-core.c.
- Patch 3 adds ETS sink support in coresight-tmc (sysfs mode, no
  miscdev, omitting buffer_size) using tmc_enable_hw_sink().

Changes in v2 (thanks to James Clark for the review):
- Extract the common TMC_FFCR / TMC_TRG / tmc_enable_hw() sequence from
  ETB, ETR, and ETS into tmc_enable_hw_sink() in coresight-tmc-core.c
  (new Patch 2/3).
- Use guard()/scoped_guard(raw_spinlock_irqsave) in
  tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to avoid goto
  and manual unlocks.
- Fold buffer size and max_burst_size initialization into the existing
  switch (drvdata->config_type) in __tmc_probe(), and generalize the
  buffer_size ABI doc description from TMC-ETR to TMC.
- Keep tmc_shutdown() matching the existing ETR pattern as discussed on v1.

v1: https://lore.kernel.org/all/20261211191316.1122535-1-ericchancf@google.com/

Eric Chan (3):
  dt-bindings: arm: coresight-tmc: Document ETS configuration
  coresight: tmc: Extract common sink enable helper
  coresight: tmc: Add support for Embedded Trace Streamer (ETS)

 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  55 ++++++-
 .../hwtracing/coresight/coresight-tmc-etf.c   |  10 +-
 .../hwtracing/coresight/coresight-tmc-etr.c   |  11 +-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   6 +
 8 files changed, 205 insertions(+), 28 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c

-- 
2.56.1.987.g2ec0ab4260-goog

