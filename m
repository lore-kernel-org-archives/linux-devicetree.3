Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635451;
	b=2eKyLeK5DXsjkuLaxEu3AHUIyr2qB/qwjpM5gacKlUzz0XVKSXLQE0Wqt9i6U4qD/zki
	 Yq5KMDAegSBzN9VLLCyPM70J+oehQzg2yT9ngsB92qdTMqQKEQyTtq2by15GnjEbYCid2
	 ZGRFzDEfi4M7FsvWgMygW6icbkpy0DGe8PnIGXOQk7NDYYBqxHuBQEH1rszvftZZ6odUa
	 64Ze7wYM8q4tV4XXE3T+4jwqAsFVtIT8/YXFEGm6xxoM2g4P0P+FbKUUJE5jD0hRv/vGz
	 /IaECmhbLreir46tc/udFR8SFzF23XMnZ3Sa3yoOeR+KMGCBnSuPUBgvoDa51nE72YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635451;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=M0mnDWcpZIhCvcGYXtHn7G0fyRzeZMO3o3GBDU+hLEk=;
	b=x+ZlwwayZ+i3LHMoneR9FnXxyKrm0wzlIzJWucQJd5D9JgE8Yyez5Rj9tvm3XcD0cAkC
	 gfDjSgEZTtQ5ZMY61PQ2uxfQY0+XPWNCXuWfe/ZggrtP6eqQfvQpz2PMfpqPULf2QBFEl
	 ksmHUGMfLXJ/rDqSO8WKjZFtZreQXLuO0knR+hz6KL2bs5XzzmFWlaOoif6EpGusr+fIO
	 ar/ly2y/aAm9oXTxJaRi+A9aCZ7h3F2EmpbuffagRKQflav/71xi6gScWt5L/aS+ODQJY
	 xfG96Hdhu+h1k64gXekOetUeGBv4IiHaj70sx+bufunF5UM/0Q6tbZltEk9/04usTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=HL8SI7GB;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40F1606A687
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40F1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=HL8SI7GB
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sG5Rga6ichDriZ4PQt09cPG+tjENOTKWudXxoK+opG0=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635449; v=1; x=1797240249;
 b=HL8SI7GBJMWb71rWHhgawWNHOfXkBBXmtT0p6gftThdx44i1HQIbvREmwiIfZAiyWphaO9N+
 b88gN1IH2rGYCmbJarh/boluiJOop833A3/Tl4THwY8SLQ0SUca2l1gX4R/O9er6EMkh5gtDN2k
 gx+4V/KKJ5vb2MiayFObzbK8NRrYiAbuv60aYaBY2jIVs4WJCUdmuG3bAtkTpm6aaaotAByIPF8
 gfbwuaht50AAWn6FygVUgv97I1pqLSBsSJxpwAKwpU40dSRE/lvhWY+Eb1jnkW5Yq17i3EdKfmL
 CqKjkzI+3SOpk8eqJSM4YYlfyG0RhH3oIzAjHlDG9p/4w==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 29fec5ca187075d8;
	Mon, 07 Dec 2026 09:24:08 +0000
X-Mizu-Trace-ID: 29fec5ca187075d8
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Val Packett <val@packett.cool>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] arm64: dts: qcom: kodiak: reduce cpu-* interconnect votes to ACTIVE_ONLY
Date: Mon,  7 Dec 2026 06:23:36 -0300
Message-ID: <20261207092345.164218-1-val@packett.cool>
X-Mailer: git-send-email 2.56.1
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

Interconnect entries going out from the CPU (APSS) do not need the
ALWAYS tag as there cannot be any transactions when the CPU cores are
asleep. Switch to ACTIVE_ONLY to reduce stray votes that could prevent
the system from entering deeper sleep states.

Signed-off-by: Val Packett <val@packett.cool>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 94081eba87d2..fc2461bc2a1e 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2512,8 +2512,8 @@ ufs_mem_hc: ufshc@1d84000 {
 
 			interconnects = <&aggre1_noc MASTER_UFS_MEM QCOM_ICC_TAG_ALWAYS
 					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
-					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
-					 &cnoc2 SLAVE_UFS_MEM_CFG QCOM_ICC_TAG_ALWAYS>;
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &cnoc2 SLAVE_UFS_MEM_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
 			interconnect-names = "ufs-ddr", "cpu-ufs";
 
 			clocks = <&gcc GCC_UFS_PHY_AXI_CLK>,
@@ -5417,8 +5417,8 @@ mdss: display-subsystem@ae00000 {
 
 			interconnects = <&mmss_noc MASTER_MDP0 QCOM_ICC_TAG_ALWAYS
 					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
-					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
-					 &cnoc2 SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ALWAYS>;
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &cnoc2 SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
 			interconnect-names = "mdp0-mem",
 					     "cpu-cfg";
 
-- 
2.56.1

