Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260081;
	b=3lfUAZapIdN+MEeI4glasPEOlu8Auq4K7hxXe3GWheF/NgMw1zcC7xoB4nQHaoD+EKCt
	 GJXWb5HOOJJa0nXDW1VpI14HM2UJ6Afj515pgLcuqsfanzjPtMlzOJUy8lNTWLPwpsy5m
	 TE60hW1UzXStf/jqhIQ9rZ4y4JI3PQDyrnRx8A7hO96S1TH9Jo37m6/OyOlhLolBZvoPQ
	 LA1KiOtQi0bZhBA4uB6IMsZwuhsqi8cEzGYS+8SF3oPq9RMd92NKNYeFASqmpO6s94in9
	 AZ0Ywyb6Cp3+cbI5LTOuCPfZwM0UyhSJ/H2bHIVVFArbyc6A4SR+ACs77hMFpkVcDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
	b=Vvo1xeYWYJ5ARRk2T01e5aGLF9FL0MsD5y/UVvZDgKTiZJzjC6//cfwgyh/qDxKS3W6v
	 vfrfCY5PMGxo/3NNkSbdAdkCDae/rjOXbCmRDH+T+jTCCYkcXmsmO/uu6LyH+mUDRXkLn
	 dGVsWlNhGIY4wL2eMtEPJGTadfwrxFoItR3fJMKECAY1hSVUVYIWqSb5CVXUGbwOuCR70
	 dlpjifQHANDhoSNq6+1RDwptVKQNRSbh1s2hH531kNsvK6ptTMT84ej6my8+akJySnf8t
	 rmDXSY2uH/hd62OlMM8kPVWuWLHAmtQzrHQW+xe8+o8q47bHIp1ziH7h40W23zJKWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUCiju3U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08F8606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08F8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUCiju3U
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjs0S2324247
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=; b=gZgalRBjIfjMRzCb
	2mf24R3F72rt48xYj1Ki7gdYvZaRzFG8tNqej3E0zVS9QHGEU7w9EbfM3roogWNd
	BvWtCfwh9DzUsDvikmNO+GbJ7y1e0opIMEr/9xNiC/ciYZWJmWJC4Cl1iV+K1RAf
	4KGFh23XAl6LA+Cv2Mnb9IoipLcYU7SusGuSXUTTgBfdEbsrhu7Xfn8v9BWFpndG
	RoWzlkqzclSzzBpe57ptBwVHfeYXS/uS0RFTC50aap0LpulG+S7x0YKbTpTXcYwJ
	YmDnKfZP7tt1XOiYOY8H3OmHXI6qrySgHHXgrYI7zmMwMPZ+zuwrijpONRmY3IZg
	wVy22w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1fxk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1608243a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260080; x=1797864880; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=GUCiju3U8jQuJkYD52ykm9aAEzfOXV9ACjVbUK7Gfs7uUHlPQKrJ6B8zii1kVBNwpy
         Y2eccfRZqukpIdwkgR65iRDO7bW5rLXzmRpyuMeFfWDDM4T845cNKgZGAkqCB3it2Gvn
         o0zuZeuQ/ou37MppO8eGUQKF35w0N0Tz+ogIkek08ftH7OD1na7/UYoeRXGff3QbyBK5
         IKXDlgwrG+v8gCv1ZcfY3MJ5jGUtDedSu6BODo3/aOjc0+hCWjZGihOGwZSz29+ub0at
         GBO+sAa9jVhHq7XlgJ2DL28TP1Mn62o6cjDPU4BquogoQaL4t+yj0Td7lde09RtVnkov
         9XEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260080; x=1797864880;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=OxMRhH4B/XUBhWaFIdRgOoQGSZc2wu2wmoCU7FifgQH9e+n1V0Kq+kaazSln+vb1yc
         5y9Ysy2LsaxHixkGBLCPqxg/UjzLDtSCCnwQXSbPv6r4qfmlJNa/lcw+Oa3qqDQT2DHy
         S+Q5RMpgOq2KVgEfOEkYdvv29LJAFJmLbl2VJynCh4Hi7TiOQCqJHGeVTLZ+zbNjSFXF
         5N7zUc4CbtJmzV0pnAG1jzXqCV/ZdLgnThKdCAtM0stIwlQpxSrqXMZne9PaedvmgtdK
         isIv1nZdi55Z1iBZIbejFEjeyRYx595cvFl9jHbWmTOTzh/j0BPFaqAWpUlB27YmNmfA
         wgTA==
X-Forwarded-Encrypted: i=1; AL+hErEq0TpTYmwJPfxeE4+x71jl/cuM3+SStpubFsRw1ByqUGxjrekecONq57CHXTK4iSR7GeqV9R11TZkj@vger.kernel.org
X-Gm-Message-State: AB4q+uG4bwW1blu8y269cCPYkh0Mej6tMwp1KMHHxdi7fp2P99mRLANC
	9tBd0GFvTHBl4IqgcOHD9/5SeAFStKgAeyYMj09fN7vi+L7hEQXvV1PXw43Qe9YkVERh04jqv96
	qx+SMhnjeIGl4xpg0kavo3PRicrFZoivFf0I3vi2jV9cmZXD8RiZtpbd1DZIcekXT
X-Gm-Gg: AZFdTZdK4N26LVhdI+BXvvAaF8jC9IaNQWKuSgnaIxGWUF9/ooh4in7pvtto7phmh0Y
	AzXK9yL+/7xqQQ8t2NddjYwhRtj4ZimsMFwhzk8dp+BPGIoIp7Nar9hiFNwW/3JIYWbxbEm7t1h
	+iowv62xy9duvMIBdPqJPffIEgNpTE+IM3f/EZkq8x/fMguZN0gRQOVZn3TOUDQMtgiV2IigOvw
	ZE82kaEBNDNMMR8vn3QKLLBEi1CNgBeqY5XJ3M89oC3qRvpFPF43TDgnqAYCHOOMMktO/QaZSN9
	BJ36ZmdnyZDpo9/rfTTP3KMCVUHlpFsH/63SykOJ93QnyHVLIE5fyQaFPAy6vPisO4HqmNZw+Lo
	bHct1Rp322gRqt6qypVDsi39xwvG6/AxQtFNW7xIFshs7N8FjCz3bMBa/6cNDrqrmhvSSJsL9BL
	MMTf8=
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287614a91.12.1797260079480;
        Mon, 14 Dec 2026 06:54:39 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287593a91.12.1797260078910;
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:16 +0530
Subject: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2927;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+j6tfZ7EAHoRCVu41rJua9cKtiL7rQjTy3QLwBuFbdU=;
 b=QjoKw2EDYU5uHehzjDflJsiMfFTx5l4hQK8EPFP4TloNwEnFDh9yB0ppk8GJsmbIAh2FWzP4Z
 c3Oq1LBMlK1CckHZ17j0G8XyGUD8k09ljBKEXZFD2HS+Hmuj1New2n9
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: y8nlykYYhzKVbRFxYSRIiR53vYqlhX7a
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b200330 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: y8nlykYYhzKVbRFxYSRIiR53vYqlhX7a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6ZJqmyB6QDn7
 KUqUxoxPM9gJOFIYpCKUG8v0Y/PwiiB9ylmAo5YhLRmv89oZIczm8EyAdQbiyL746ibz1t6B3mm
 IOjb3esgF6hFIHB/0ph+CEV/2wsuwGZVwZA8LZTAO5yqUja/NMBebw/5tFuRzcpySpVrNLZJ/hE
 vqBhbTjsMq38uYGI1OlWL0aGJDaytUQq7Ks+3hkB96+NCwaMCSePBsb7m/obe2hSvuVimsqwyTg
 NEweTCJjgv/m6szvZUB0r/g38Pm49wsQktODsB+uSE6P5qZSTTlzQN48+xgzXI3hw+CyQHIrGB2
 o+8TAdD0noPkKOoEhF9zizSzVoW/O3MOYJEBXJ7QQUDw1yry2vEVrumjeHwsj9KvkzZbMSMr+8O
 fEPl1S8rAeI6xskrb3p5JTBphQFw4vdtDuepNDz3Go3tiEEMh7FNqyCCwe1l2KypNmMR8UEjyHV
 LjB0WxzhcoMgJmYCeOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX1RN0kpAEI8aT
 oDIOLSGqQoTJNriqiBEDcQyamW+qnCi12/3j7VcLDRRDVD5Kw8nRIgUTWmbY7ibYBxvYz7FzZ1V
 WUj+fmlS48qBiIJC6QbbeUgbjfi7hc0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
backed by a new shikra_data descriptor that enables the three NOC clocks
required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
and the 36-bit DMA address width.

Set the NOC clock rates through an OPP table to ensure proper voting of
the VDD_CX power domain. The stmmac core enables stmmaceth before the
glue driver applies the OPP vote, both at probe and on resume. The
glue driver selects the OPP before enabling its link and NOC clocks,
and releases it after disabling those clocks.

Shikra's rgmii-id configuration supplies both TX and RX delays in the
PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
sequence. This descriptor supports RGMII_ID; no POR table is needed
for that bypass operation. Other RGMII modes produce the shared probe
warning and are not supported by this descriptor.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: describe the OPP sequence in detail in the commit message and clarify
the implemented RGMII_ID support to address queries raised by Sashiko.

v4: set phy_managed_delays to true for Shikra and reworded the commit
message to clarify concerns raised by Sashiko.
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 1da727fb8c59..0201ba2e3158 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.setup = ethqos_scmi_setup,
 };
 
+static const char * const shikra_noc_clk_names[] = {
+	"stmmaceth",
+	"axi-noc",
+	"pcie-tile-axi-noc",
+	NULL,
+};
+
+static const struct ethqos_emac_driver_data shikra_data = {
+	.dma_addr_width = 36,
+	.has_emac_ge_3 = true,
+	.noc_clk_names = shikra_noc_clk_names,
+	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
+	.rgmii_config_loopback_en = false,
+	.phy_managed_delays = true,
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
+	.setup = ethqos_hlos_setup,
+};
+
 static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 {
 	struct device *dev = &ethqos->pdev->dev;
@@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1

