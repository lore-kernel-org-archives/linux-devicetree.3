Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613202;
	b=o3txzLSdHu7G2t8BoH/LrLo0EbkxlT8Lctmz6AhIrnUE4IihjfGda2D42qLyQcIL0EY9
	 8EsfMvT6IcfkoGf+HvWvtr+YxcBidC1ZcRDgwnKc7GupA4WnenmiY+YiBuY0Yjd9+vYEJ
	 ZN9xS8J1hxfR2bhajvIYWZAKifkkv0lU4G6bNfeWQHljTGhYhq162qNXamQccAXQID+34
	 3jTO+57AEz3dx/1QMNdup2TlUp9TsA7/Pz0Yt8Tu+mr/K4XRz9fOjC6qx9F9IKljPGeFM
	 Q1msxq/+AhrZO+kOYx5yy5z8AeCtht1uNAelGtEW7Zk5ukOykDhAGtC33WN7lryLvKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
	b=wozopyPSaCxYDmt21OpsCNaY0AD0Q0w+H+OgdJGR1NVlojtenM8BGE2Z00BQ+eVKwtlU
	 H9mQ2D11FdPp18jbe/RE3YR0K8dbEUBtnjJ/yYwb+hlJJ7/omF84BEkNEHVSFQlfQpQx6
	 7ymflyODKJaisL+hBsj03cJjuHbmX31sX2uNC/YUF2crLTfaivaCGbCaxQbrYVa9ouVDN
	 ZIbadnnr96qpY2AiaiXIOjMPePBDVD1K1Kmd3ccMmJv+omoKhJE9NKfkIzcTpsx6wNjt6
	 QlVP9IRT0VGpMIukkFQHPBvZR1kVg/uXn0D9kuAZIeBuC//qQKoLq3Qm9QT5MtvSb4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HSXIS7t2;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC255606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC255606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HSXIS7t2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3250313a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798613201; x=1799218001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=HSXIS7t2gwbrURfqC43IHB0Kq1RsvcM0coJNLiwf2pyngad+jCetaJDwjg2L5BULNI
         snWDkZeCUllJOS6MpzshfJ3csBvO+dq8vmgRTojJeV3/8lI4k1T8Yp4qDn3FL9cvj1R6
         VHOywX+fbi5imdJ3X6ONFHcQxP2gpfcTfz2APmulN1iEhmYamFLqOysyPrHduaLXM0Ly
         uH8/eUljybpqatAhqgzlNT2eE4LD89MPJB2+OeduYfc9cYGuS9kdM9evHYG7ZA8qc1n+
         54bYb7+LSVb/sUZ/5Hj0Xfo4/NrQX3S1jRngELYWrYuaJsmUHSmST+c+L3IVxx5/j7mP
         dPdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613201; x=1799218001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=H6UUGlmS7sPUOYtzFhTeaOUi9b6rFwcinIC3RHuXlaujeuu7ku2r/qvIwYnbvvyc8J
         Fmqrx1wUsmvw+lfyvek3/pJOeFiPYmk1OtFHi+OlhEQ0wv1Q3NMO4aUnlWCxHVTEgURp
         23nC7C2C10mrmSPEog4mhvrztVRZpICHlM/qSAdh46R14DTcqy40/uEHLj78sV1o7vOt
         KL06oj8ESu1tb2hhIJU0Cp/HY6ASBCm3VROFxEc5m330BY1rK6tyGIpkI6uWe6UWrtef
         t2fhQhhKxCl96dZFbnjUWr31Ffsin1ingeYZ9Eh0nEJpLYWhjDOJqY5Swi7ZLDbJdyEs
         RqkQ==
X-Forwarded-Encrypted: i=1; AL+hErHsNf1JoVJT0QLFdLossAfQ5JXsKQ6+xn4m42arE8tNEBnXuKG/PiQukkmUaWMAeR0HeeVSLsYTP13l@vger.kernel.org
X-Gm-Message-State: AB4q+uFue7Xd6MVMKEJ8GTjifhGFuu5NelWQYTyVkTn+5sE1i4U/MYRU
	bVuDveoa3T2nPHwKHkKGbvEU67DwCbP2H4m4LGXhko02YXCiDMPwUxzNNPYgufKkWIw=
X-Gm-Gg: AZFdTZewXBha+lZJYNYVLdP4PzzH9xLc6FL8b6P1MXPdHe4PZM6CpOm1qi5o/41knGV
	JSBCwzCTS1vNQCNb5JWMKePMK8VokWkG4XiEneRJ2I4vJhrPDJ5VRVH/ZCqV/6JbXigX1lvzi/i
	q95GCwYwXnZpvpp5SEgcPb9puRhaEtWMC8+fSzeiiiO2+2Z3+pYEqPgNQmztsSPBTWZC0rkbWVL
	Cy8AAxvMGkAYPmWP4M/+W9kfL1B3MnGZOSwVMe0sio/12H1A650WaoPmckuokoPnlA3IntMz9Ki
	7RgoGhk7X8vX0765QMq6uhPcg1IAochgqsZGuR5g0aHzgqwzJNqHzntER58tsalX6XsDnYk8Wg+
	g3sbBoCE/Iz+ifEecCa36O7HjgTi4dgOYlV/w50mwgvu+rzun311dlh6ltXuuly6XUNA0uYyWA1
	RHooxselp3psx+k1PMgSpDY4ZfAzY7oSseve1DU8U4s31dGHzuOOC22yHB7QGzQX5WfSGUelL5a
	290H0dxshfhrBxrQu2D1C/Gd9qRLlrtFkUL+Xx/eUUD5cX9VwRcjHPyFTF0GlKFE/J1V0cqJQbP
	7UwJXbaxbBL2foGNbJwqHDlsRTp9HGV2TJns7j1s5lLZBewXZHH5zTAQee0rn1aKhK4RpQ==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr13298647a91.44.1798613201044;
        Tue, 29 Dec 2026 22:46:41 -0800 (PST)
Received: from localhost ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm41333303a91.11.2026.12.29.22.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:46:40 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	samuel.holland@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed, 30 Dec 2026 14:46:38 +0800
Message-Id: <20261230064638.4144215-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-258551@kernel.org>
References: <sashiko-outbox-258551@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Below are my responses and planned updates for v2.

> [Severity: Medium]
> Can the 0xFFFFFFFF sentinel in #access-controller-cells actually guarantee
> that no access is granted?
>
> Because wgChecker matches by address range, omitting a partition only
> denies access if an unspecified catch-all deny policy is active and no
> other partition overlaps the consumer.  Standard DT marks inaccessible
> devices with status = "disabled" or omits the node instead.

Agreed on the 0xFFFFFFFF sentinel. In v2 I will remove the sentinel and
change #access-controller-cells to 0 so all partition child nodes under a
wgChecker are active and enforced by the provider, with non-overlapping
address ranges.

I will also document the default violation reporting and lock properties
(sifive,bus-error-on, sifive,interrupt-on, sifive,lock) directly on the
wgChecker node so the catch-all policy is explicit.

> In addition, sifive,wg-region manually splits 64-bit base and size into a
> four-cell uint32-array instead of using standard DT address/size encoding
> or uint64-array, and duplicates a peripheral consumer's reg without
> defining mismatch or overlap handling.

wgChecker is not a bus container (a single memory region can sit behind
multiple wgCheckers on different ingress paths), so ranges does not apply;
and the protected address range is not a register block belonging to the
wgChecker itself, so it is kept out of reg. Keeping a 4-cell
<base_hi base_lo size_hi size_lo> uint32-array follows the usual 64-bit DT
<hi lo> cell convention without requiring /bits/ 64 in DTS, while
uniformly covering 34-bit physical addresses on RV32 and 64-bit physical
addresses on RV64.

In other words: sifive,wg-region is not a 1:1 duplication of a consumer's
reg:
- A single memory node is commonly split into multiple partitions for
  different worlds.
- Conversely, one partition may cover multiple adjacent MMIO peripherals,
  or a device with separate MMIO domains (e.g., APLIC M-mode and S-mode
  domains) may need distinct partitions with different world permissions.

> Finally, reg allows an arbitrary 32-bit partition ID while sibling
> properties configure hardware checker slots, without specifying whether
> reg maps 1:1 to a hardware slot index, how overlapping regions are
> prioritized, or how the default catch-all slot is configured.

In v2:
- Because #access-controller-cells is now 0 and there is no runtime
  partition-ID lookup, I will drop #address-cells, #size-cells, and
  partition reg altogether, using named child nodes matching
  ^partition-[a-z0-9-]+$ instead. This removes the unused numeric ID and
  avoids any ambiguity about mapping to hardware slot indices (the trusted
  agent allocates hardware slots for each partition).
- Partition address ranges within a wgChecker are required to be
  non-overlapping, so no overlap prioritization is needed.
- Default catch-all violation reporting and lock configuration are
  described on the parent wgChecker node via sifive,bus-error-on,
  sifive,interrupt-on, and sifive,lock.

> [Severity: Medium]
> Should M-mode firmware security policy and raw hardware register bitfields
> be encoded in the Devicetree binding?
>
> The partition child nodes embed software-chosen policy as raw register
> values: arbitrary DRAM splits, a 64-bit WID permission bitmap in
> sifive,slot-permissions, and hardware slot control bits (bus error,
> interrupt reporting, and slot lock) in sifive,slot-config.

Agreed on avoiding raw hardware register bitfields. In v2 I will replace
sifive,slot-permissions with semantic uint32-array properties
(sifive,read-worlds and sifive,write-worlds) and replace sifive,slot-config
with semantic properties (sifive,bus-error-on, sifive,interrupt-on, and
sifive,lock).

> Existing access-controllers provider bindings in the tree (such as
> st,stm32-etzpc.yaml, st,stm32mp25-rifsc.yaml, and fsl,imx8mp-aipstz.yaml)
> do not embed firewall policy tables, permission bitmaps, or lock register
> bits as DT child nodes.

Unlike those bindings which only describe the Linux-visible side of a
peripheral firewall, this binding is consumed by the trusted agent
(holding the trusted WID) — e.g., M-mode firmware such as OpenSBI, and
possibly other DT-based trusted S-mode OSes — to configure static
boot-time hardware partitioning on Worlds-capable platforms. Having the
partition schema here allows the complete platform DT to be validated
with dt-schema in one place.

> Indexing sifive,slot-permissions directly by numeric WID also freezes a
> WID-based DT ABI before any RISC-V Worlds or WID bindings exist under
> Documentation/devicetree/bindings/riscv/, risking an incompatible ABI
> once those bindings are defined.

World IDs 0..31 are the 5-bit numeric IDs carried on the interconnect and
matched directly by SiFive wgChecker v2 hardware. Referencing those
numeric WIDs in sifive,read-worlds and sifive,write-worlds reflects the
wgChecker hardware interface itself and does not depend on how future
RISC-V ISA DT bindings represent Worlds extensions on CPU nodes.

For the preview, the next version of wgChecker node will be:

  serial@c0000 {
      compatible = "ns16550a";
      reg = <0xc0000 0x1000>;
      interrupts = <10 4>;
      access-controllers = <&wgchecker0>;
  };

  wgchecker0: access-controller@c1000 {
      compatible = "qemu,wgchecker2", "sifive,wgchecker2";
      reg = <0xc1000 0x1000>;
      #access-controller-cells = <0>;
      interrupts = <80 4>;
      sifive,bus-error-on = "read", "write";
      sifive,interrupt-on = "read", "write";
      sifive,lock;

      partition-uart {
          sifive,wg-region = <0x0 0x000c0000 0x0 0x00001000>;
          sifive,read-worlds = <0 3>;
          sifive,write-worlds = <0 3>;
          sifive,bus-error-on = "read", "write";
          sifive,interrupt-on = "read", "write";
          sifive,lock;
      };
  };

Thanks,
Peter
