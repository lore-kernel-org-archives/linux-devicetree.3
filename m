Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645418;
	b=CNL8F3GR8WChEcArcup8IG8ADg56xv/wDCNnhhzHMf6F8HFGiYtOgcpHlF+EzmJmX2Az
	 +7E5+Vt6uY7QpsY+6LJofj5b2ci7FW01T5UIuXvsuNc2GUOXlSpIXd621TLGadwWZhhNi
	 /E9cbwf7iPs3D8+9vT5NwHMZgdO3JP3gEQQEGpdVuxjYbmSNGz9mL7/KDMnUTuImzPnVJ
	 EJPAw0fqpWszO9qZATVhcJayOJSlmkCJuHS5mDXFlviutJN2fBEwl2y3UfIlq1skCkM4z
	 tOxnEf0JqlSvVpQIoGtm6elL2e2+BI+cdtzQB1sswpAqZnWzCRpc20OMF4reD3hWqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+2OXgjGxiHf6e08wnDuYEmFm+YW1o+EU/CaXYaOtVnc=;
	b=phwYRy5GiIKq/XNOJHUCmd0LrDJZw562r52d2N1kBMwFCFG5RGgOOlcQv1K4Digv6P/x
	 L4a5P9wWrRB1sqfnBA+fL/OrdyxhpfenwUVU1pCUyfBuGzLrBbAZFcDgdllLFz21iBe6i
	 t+3T7HdRst4kVQP6XXIBFHjov+KTHRMXFI5FXM373Jka0ib807gH7KB3z+xAG+uVd/+Hi
	 hsCesdM/P+aBSTDyz+XpFMNDn4ByCwWaFvukkyy+Teb70KVI1XJRHpNV6xcm+PelsEvbW
	 qHd5xB7ITPXg3PuR1LbLixENphXbGTaOKAWSjRQpcV0ubfN7vROQ9W23gRN2h278RhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCNusmTV;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD6B606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCNusmTV
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386ab9ab619so5211901eec.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645417; x=1797250217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2OXgjGxiHf6e08wnDuYEmFm+YW1o+EU/CaXYaOtVnc=;
        b=YCNusmTV6V7EOJwVSXTEtEVxj8e0qWI8gckDSrTv3uGUpfEo0vF5rRuBRoxl0obTuz
         ymUJWhDIeWFCnxUAKk3M1sSzW8c3fk/4FxsACqmBI52U3pxFsWFGUZnJb62A2YLuECuv
         a2doBGqfhOdAdW7iLymSu6wQsZRR5435Xo9ZFvIwCxU03FjRxWEt7C+xyBLHzETc2Cn5
         JJgkIJFXfOS3uHePKZc1XV/aiAE06lUXtz4LkiTZxlwc9dzgre+8Xv4s0SvXuDkY1961
         3tRrwirtRCpvNFZXMuHa//8nGiDjVgvG2uGBYn1PT094eAofgMbudyqu+S13ImGJH8xa
         AoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645417; x=1797250217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2OXgjGxiHf6e08wnDuYEmFm+YW1o+EU/CaXYaOtVnc=;
        b=fgqm8IJtuIFdt4pM4WYTNLZGMrluUa9F0w3HTBbHYONTRB5bqBc4KlY4S3Mz9i6VX8
         QYHfUV2xMzaqdAYP9W2g78zVpJy0UVe4SgB24p28yIXbUbj+Un4Jik3dp9MaTZSCzKBC
         ft2pmHMnw9NOqex/mNk7VNSIF1cqSJHIZquPDOoJ+anmjmN1uB9CcHSKr75IySWzLd5j
         NcYIT+eLSc4JfYdMVZNDu8B6P26beldOIntBxH+zi1KJRaOXeT/7qIDkwAMM6OXSbVE2
         /cSx/DxSP+/JDljN4cvR8mA/KmI2pjRvL+sBflyOmk+tAiSZixqTPCual8jmbwKg+gyO
         VA0g==
X-Forwarded-Encrypted: i=1; AL+hErHhhkeXf6zrCbDt4ewXMmsWKX0U97p5Lq5mlR2qpdfcyIiOTwzy7mePA9GPJbVV1LuOpNWd9dsSj4Sv@vger.kernel.org
X-Gm-Message-State: AB4q+uF1a2840+Jv3hQd/q4csvrc+GnkeHTlVc86H4lcY60SztWIkUMA
	bzo1ZlH8tA0Ul+/R6fe4lsrNREzaKfPY0MM3XPmVLkpPx0fnTuT1ztUE
X-Gm-Gg: AZFdTZftHjg27wbkxdDmIFs0oD95TUiHeCi7m5wSW2B1Q87giapGoyPhfgsUXAD3K7Q
	zvTKUKTJd4aRtJ4Cf1z1HuO1kLPTnsQOLo8CU8KEsQqKkUrZ9w69rTuoAu3n/MjhhqXpi7fKGBD
	8RiYqC7w9N7596TJTb019rB1DoShvdau3YrYxZ+hAePeVN/KVZiRzZ3WH1xOKeI9dUjAKO27EQA
	mLIWnAh75oUkUQ1YrBVu66icm51YwyxqqfGACzz9Bg22vVIKGmhFego0YDZImyl+CvmMp5J5jSV
	P38xPx9DlfOZKBDacU3WqUARHzTUpxAs72Fr19alrZ1xZcvbhQyVL9DE9jWHOqwBSA0rHtCzjLh
	X/gY6FCB7pwL7+eYzl7iBAjoPjIsUdEXqEnsM0cOr9pQOyFSVKrUk6dguNhSijp3mZvyi79xIHR
	61986KeBfigtgd6lt+XoANVTpVAlvmlsPP0w+UP/yiLjUZMEOgw3bptNMYD3NSiGQYh2Szkt0Pm
	/gXq5WdjWj6YIrShpzkXhdEwym24gfu3MSP1EP7tagE560PxW220LHTAyGdbaYIJxQxtzlw18ox
	s5+YgF3Y9hU=
X-Received: by 2002:a05:7301:92d:b0:386:b827:de97 with SMTP id 5a478bee46e88-3875215c56cmr11200672eec.34.1796645416401;
        Mon, 07 Dec 2026 04:10:16 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:16 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 0/3] net: airoha: npu: keep NPU-shared DMA buffers in the NPU window
Date: Mon,  7 Dec 2026 22:09:52 +1000
Message-ID: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB, as confirmed by Airoha [1].
On boards with 2 GiB of RAM nothing keeps the buffers the NPU reads
and writes inside that window:

- the mailbox buffers are streaming-mapped kzalloc() memory, which on
  arm64 bounces through swiotlb; on W1700K the swiotlb pool is at
  0xff6cf000, so the NPU version query reads back 0.0 and mt76 does not
  bind NPU offload (this is the issue behind the earlier "use coherent
  DMA for mailbox messages" / cacheline-buffer postings [2]);

- the coherent buffers mt76 allocates on the NPU device (NPU TX/RX
  rings, HW-RRO and TXD buffers) currently land in the window only
  because of early-boot allocation order; reserving low DRAM away makes
  the SoC hang right after mt7996 firmware load.

Patch 1 adds an optional "dma" shared-dma-pool region to the NPU
binding. Patch 2 attaches it as the NPU device coherent pool, so every
coherent allocation on the NPU device comes from the window. Patch 3
moves the mailbox to per-core coherent buffers, which then come from
that pool.

Streaming mappings are deliberately left alone. Packet buffers are only
passed through to the WiFi DMA engine; restricting them with a
restricted-dma-pool or a bus DMA limit forces swiotlb bouncing and cost
~22% of host-path WiFi TX in testing, and the default swiotlb pool is
itself outside the window on these boards.

Testing: the driver changes of this version were tested, backported to
OpenWrt kernel 6.18.60, on a Gemtek W1700K (EN7581 + MT7996, 2 GiB)
with a 16 MiB pool: the pool is assigned at 0xbf000000-0xbfffffff, the
NPU version query is correct, all three bands come up and PPE flows
are bound under offloaded WiFi traffic, with no warnings. Daniel tested
the RFC version on the same board with 6.18.57, including MLO. With
the RFC version on 6.18.55 and 7.3-rc6 all mt76 NPU rings/RRO/TXD
buffers come from the pool (~10.7 MiB used), host-path and offloaded
WiFi throughput are unchanged versus no pool, and boot still succeeds
with low DRAM reserved away. On net-next the series was build-tested
with W=1 (airoha and mt76 incl. MT7996_NPU, at each patch), checkpatch
--strict and dt_binding_check.

mainline en7581.dtsi does not have an NPU node yet, so there is no DTS
change here; boards using the WLAN offload need a 16 MiB pool, others
only need the mailbox (1 MiB is plenty).

Tools: patch 1 was originally written with Codex and patch 3 with
Cursor; patch 2 was written with Claude (Anthropic), which was also
used to rebase patches 1 and 3 onto net-next, rewrite their commit
messages and prepare the changes since the RFC.

Changes since RFC [3]:
- dt-bindings: allow the dma region without the optional ba region in
  the WLAN layout (Sashiko review)
- npu: move the dma pool setup into airoha_npu_reserve_mem_region()
  together with the firmware region lookup (Lorenzo)
- npu: airoha_npu_send_msg() no longer copies the reply back; the only
  SET caller that reads it, airoha_npu_ppe_stats_setup(), asks for it
  explicitly (Lorenzo)

[1] https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
[2] https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.com
[3] https://lore.kernel.org/r/20261024154150.45733-1-gilroyscott1970@gmail.com

Chris Scott (1):
  net: airoha: npu: attach a coherent pool in the NPU window

Daniel Pawlik (2):
  dt-bindings: net: airoha: npu: add DMA pool memory region
  net: airoha: npu: use coherent memory for mailbox messages

 .../bindings/net/airoha,en7581-npu.yaml       | 41 +++++---
 drivers/net/ethernet/airoha/airoha_npu.c      | 97 +++++++++++++++----
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 107 insertions(+), 34 deletions(-)


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.53.0

