Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635455;
	b=vITdYndmEmBnUfSo6rQYbqGMHM1D3iUoCxX1SRy9ZyAfWhQGATsRfT0NohugzIzdRmOE
	 wSXoElV0Lfkp8L1QeDF1tQgKmBeb0/FJ/Jua/CwPUPOKXLAjC5XEGubZLGIPamRHTGuiN
	 Zv/SSeaRt8LWljK2HwFLu7vcUPwpTUajc6LC7w7NDcLX3vZGNTNSf+/mMCywdsFUzckcG
	 dUedhjP00Zy9UjvXRFdEil3Tj84UG6RZuWxtBktINNu3o+4XbVPcImoJXkcnC5ba1K0rm
	 B4tATeRvhVkEiVRmTjtVivuLf7HjskJbhNyq/9oScSBPcn0uD025Mluw4IVHKrd68cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635455;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8am+l/Yw1gcF1/9cDIg1QELhv2o98HjmNXXvgp4trN8=;
	b=PsT8FJqUrvZomGiOYXCmKuL2cPxhX9qIwkNeqtdga/EWhYaVjVxf5N87DUCmsIJwIqmf
	 L9yEv9Dapii9AtwDjYB/kCnOSnRQZhWt2nDN8bXu3bjDrrje7qYv8BsMcGr+CxPHDwXDV
	 CQMITYMvyWQsLjI7PVjmpvED//Sgl/nZaRQQKOwrXlNu6D6aIU9VURl1OjXfuDnFo0KAL
	 nIIyB155LvyePJuzIm8rWC3I3JovaA8ZFFd67AYgr9c4q2KlR1Lh1kTygcGons4snLX1M
	 NAQTbjm3kNCfKJlze3fXUqzhbzn9goazjMaSdC5ynuz7QHUydv8jWu+awVTpEil5CzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=CWHmb5o+;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0032B606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0032B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=CWHmb5o+
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=a1ytnHTXKe+HPOLgJY+B2rS0aCFYC/l7EyrS/jW4m5g=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635453; v=1; x=1797240253;
 b=CWHmb5o+h64THfGnEFwuGQ28HgYgVNcPJpcGW9ckcJHNMTDiPeerdgdtjG+uPw+NyV7hRMgg
 IGIHt6Sae6yK6TG/+RcJynRhfi4HdTCIFeBs5bRKBy3U+JvQJkZrpFzCM92CNp9ZHK5Ego3tSKr
 HSPUlj8uboywfW8biC8RTZGMsOXAhGGKqL74he9BmOFJK1ne/mIkfRKjLTQpjtypP3ZB4zDiBdT
 RCoFaPL9Fcnruj+I4HDu7Ll+Z0Tl/7rTYgeFZr2HdpMX+agLsEKVeqCOpwdYxeqxgvdt138yCCR
 oTfwIj/wf5adElp9ZGnAGpVnxFt6WnyoHKOzdXWB12RTg==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d1214bbfc1f18510;
	Mon, 07 Dec 2026 09:24:13 +0000
X-Mizu-Trace-ID: d1214bbfc1f18510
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
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: reduce cpu-* interconnect votes to ACTIVE_ONLY
Date: Mon,  7 Dec 2026 06:23:37 -0300
Message-ID: <20261207092345.164218-2-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207092345.164218-1-val@packett.cool>
References: <20261207092345.164218-1-val@packett.cool>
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
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..3f713ccdd8f5 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2233,8 +2233,8 @@ ufs_mem_hc: ufshc@1d84000 {
 
 			interconnects = <&aggre1_noc MASTER_UFS_MEM QCOM_ICC_TAG_ALWAYS
 					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
-					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
-					 &config_noc SLAVE_UFS_MEM_0_CFG QCOM_ICC_TAG_ALWAYS>;
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_UFS_MEM_0_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
 			interconnect-names = "ufs-ddr", "cpu-ufs";
 
 			status = "disabled";
@@ -3004,8 +3004,8 @@ mdss: display-subsystem@ae00000 {
 					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 					<&mmss_noc MASTER_MDP_PORT1 QCOM_ICC_TAG_ALWAYS
 					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
-					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
-					 &config_noc SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ALWAYS>;
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
 			interconnect-names = "mdp0-mem",
 					     "mdp1-mem",
 					     "cpu-cfg";
-- 
2.56.1

