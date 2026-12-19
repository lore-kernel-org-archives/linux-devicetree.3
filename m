Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644159;
	b=ioZChdaTXDDLKahNqC9OBN16dAFMGjHZ62nV1ay3Es/3rcjUAhunAGRi1cg9L+XLBD5o
	 gRdp3d+jLLQg5DsT3rCn9U2fAphgStnyQ83ElasnAiFDXj1zPANOzTYDsQQ8Ch/h4PiiQ
	 JfDmwig3HIsm6NlS/4Pwf6pw+9rBcLijLEGM3t15ZxUEXZR10hiM5xbpO1F5JDb40ycgP
	 v5L+yg1oHRo1husZEgzj7U7YFI2bqQrdJkei572+w6FzxQ8+zb6AZpUbsUia3Kyn19ESX
	 ICYb1oqd1Mim5WFLKE6kublFjyctPiuwOIrZG6FW84KP11fWHyhSVIaGq2ei5Zotc6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
	b=DRAgTBN18+C4u8pAZnSyV7UYLhcEJKG1/xOPoGcSs8OMYsu13MErj5t5Zcl+mhbLeW3W
	 mCB5aLaoqZYCRSwghS1AUxYNafULPE0pKbAMj8/jwwKN4SUdS6AHaR29MiDlqRrz9xwhW
	 QPQyWG9R9GlcGM1YInvM2qD5QdjGmdCWwNoYyZCWL7y05J71zIYUKP8yrtzQQ2nZu3olm
	 CWjLYwibg05+1HjNkTNRHMBpwSgNtBA3YjEkr4c7MC1SOf4c18nATUh3WWjDmZoH3ub0W
	 EPu50AOgqXBhJJEuj40+dhfrfgGc20BKCrsEe3ySS7F+Lei6U3kCBlpUrDK0wWidvVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zpqyw3Lv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AC6606A32E
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zpqyw3Lv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0geUq4193842
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=; b=ZbjoDmq85C/Tofzd
	04++1h4fT5mNkiksA49e9+/2exrpJB3EBDGdmNT2kxLKRwTIufsi8REbqWpumWnJ
	JGMeaeGBv8LOse0bJToPmDpIYBAXtdIVTufguzLIxgPzGPghJKzvJEKY+JZ11h6m
	GFiNnw/r8K6cqqS1F/nqYAHipYUC9UkYbkPVIzDSLUgCLOkXOKUU/qbnSZe0qsN9
	fEwJzLXpBVsloHSgytj2IaC+WxI9kLTVw05B9e+HgJqwO1Md3M9J56e7eedau6X+
	fqN4JhXdU3no2ZvvF5ltqtiNThpu/DZrjGQsWOFTFpJK6Bkq/Y3k8xjYDoYbmCSX
	4g678g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer40j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so2276633a12.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644157; x=1798248957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=Zpqyw3Lv23DY7QlvQKEmUYFu5UdOClvXdYBwXbCuxNKTg03t6AWeX4ihZ0+cPDpmlF
         v0kEN8ovGoq7e15iUFAZ/S9/kbTkAL8mpxd/PE3LgjYcIxdYajOCsqiLKa5r4lr/ftiQ
         0BsA8rJj2GHHM4UZ63gQrsfqhQGY2j6yVOqrQ5VljFCvXMWQUs4OdFdAijwtVN5qtohD
         mq+/7DCq8OJPi0Ck2KByYpQzg+dAH61vfdUqAGTuzJg9UTEM9O6JTeJUWi3LDjMVCXWO
         5wvXYMXqb8fM5Nm0D39293KA5od3jNagriTNxf80CxS6kOvw4Q9nMoBhAqIEdFz2x7pH
         K2Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644157; x=1798248957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=S7u1L8vlgHtliSDLkSqcp7IDJJRD4QRd5Q9C7o1CuVrlwAeb1TbpauMIJBa6zI72ZV
         X0uYygdE/c5rDC6URHaKCaKPY3Jv8TuW7TDtx+HFtMtNjJ3QnD52wRzXI84NDj4/QV3E
         73pDprjo24Qvbh+n7WQOfGBQME3t8315dtDKATjKM60xtnK3emOPNwckQuNmOEJuRiaK
         9sSeXxWfuNIQ7mFZT70K/ghvMACQM3kVRFV3fjeYgk93QHfxXxDIZawHLMPgwqQ/6btw
         gYK9Su/hvH3xl9kmN+R9U8I77/byxkS4o9btv2es0DiTM01a4NmSP5Vw8pPOKWtE7igW
         xTtw==
X-Forwarded-Encrypted: i=1; AL+hErH3El9nGO7j+ZHSfXHALO+1dDaPP1SzUok5NVRIt1JWLz5JqI0q7A+RGZ6scI/GQs4scUiWQGtDlyx6@vger.kernel.org
X-Gm-Message-State: AB4q+uFOeezi4Mh49kB+ihtL4Yo16BvF/R/WHTzpGS6hgbgUx7uJRnBC
	N5LVOAJXWvEa+RcTIpuU1fztNXLZ5DVnIAOIORE3yGXfbXAMXkzrNJZrH1gltfH3u8Zz3Z2hbcD
	abeLa72LeOZVcoewdE4h5kbXGEnhHXe1ELmp1ZEYc7YY2gGzh4drvkpxTLe8eBx+M
X-Gm-Gg: AZFdTZeoG23Yh/9WtrLssFu+M47ty2klOw7c7WUFLIDPntYoqAwp18Qarj6XnNy9Cf1
	jiiyuhNaA2GrUD34BXrQ4lFI4ghOliTOqDCuMGWlIXtcyp0rIC+FUvzkpF/7RaJ6JE7ZCW6w0yv
	m002CHQsPNzZVBCn1hTqUnRA7veuOrhfxnYd2sgNhXzpZsD2KIfFVhNNtafj4K4oTmBAXWVOGop
	leh0IIvBJaCRUXr/K/itseeAf7ofNfC3/5QM66U3FL/TqjIQCFZaWDYEgN2LY3JogezKq0dAIzR
	YExasXEzqQB7yjS9N1jP3FrG3rnSsL4/qn5hl1RHsl59fGbY0yEC9lqHq2stHcN7fAZCTPdNwZ3
	9h9UElwOxTYcDO8FYkoXtix0HQkXaYAx4dXdoonjKhM3fWofKa/Kf+CXBvG+NxiBy3ejsVYlW11
	K01RS9lErChtjlsKWSs2U=
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159208637.45.1797644156851;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159190637.45.1797644156374;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:46 +0530
Subject: [PATCH v2 10/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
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
Message-Id: <20261219-nord_ep-v2-10-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2482;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FC1bd0RED6sswov+4YoWFYELCH3BOFrqCZueWQiENzY=;
 b=1qBousGr9OuaJaGl8f8Bv5QUsMVJekeFXJ67Q0hFc+n79j5psZWQiEQs3zUfqTbzF8nhGPoM2
 8wJQ331mmJEDGenl96OMoknwq7gsnAhzwi3Japa16377EcBOcJ05m+F
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: mmbfLd3kkyjz8HLezlgqOzhwx8kvTGJy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX/FAxPXX/5XTl
 ffkgoX74TOjVCw8RgsfgpT8af5X9Y4du4jH0gvcFEI/pnWtO/yzuRE9WkguLdv1jTBLVM7FuVLr
 LfeUXzm4VuXycSmDgnE+w3pklSdyi8v/FEU0KjIRYOf1U15V6uCCKx4RVLq7Qh0QR0IbQyyz24t
 nYEJDNquvlvkEB7akE28rmSOBVCTfAJM/9ls7tUDrGYP19UETzsf1+AGdInLunTyrVZ09XAWEKH
 Zr8sKC89LmRryU+2j0O+LsqgO3HIm/vHkNrd04qcxOPlq4CYEE9B3q5e6I+u/N/BoNyY+c+jsoE
 FtOfdE1ApnlmZEpZgM0TzAH3qbk9b61/sIdwirvXSykjfvYpa+iWhNOCB/2cjkotkHWNgvj7usc
 WGI6OMmeDdTnoVo2nzhXhx3qz6qgQrp7/vHc07oLAg39oj3hXaBO8LiyvXCiHledcssoSNT86vT
 aLjo0y0UB6bd6ip+cqA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25df7d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=v3XsYOnbjY9NYLbxQCcA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: mmbfLd3kkyjz8HLezlgqOzhwx8kvTGJy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX435KMuLTLWdc
 gaejK0BJPr74FPy/TdDu7xYVKDEU3LzdDKwIw5UOT2ldQu5Gf0SRAwcKZV4b0gS+f3MRCgA+9E8
 +kf5LhRrNTx0+B/ahN+7zGQsSA7NJTA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add support for the PCIe Endpoint controller found on the Nord platform
via the qcom,nord-pcie-ep compatible. It supports HDMA, overrides the
NO_SNOOP attribute and disables the MHI RAM parity check, and is MSI-X
capable.

The Nord HDMA block spaces its per-channel register blocks 4K apart
instead of the dw-edma 256-byte default, so program edma.ch_space_sz
from the SoC config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index a95b86d08be7..2072a959fd62 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -171,6 +171,8 @@ enum qcom_pcie_ep_link_status {
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
  * @epc_features: EPC features to advertise; NULL selects the default set
+ * @ch_space_sz: HDMA per-channel register space size in bytes. 0 selects the
+ *               dw-edma default (256).
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
@@ -178,6 +180,7 @@ struct qcom_pcie_ep_cfg {
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
 	const struct pci_epc_features *epc_features;
+	u32 ch_space_sz;
 };
 
 /**
@@ -914,6 +917,7 @@ static int qcom_pcie_ep_probe(struct platform_device *pdev)
 		pcie_ep->pci.edma.ll_wr_cnt = 8;
 		pcie_ep->pci.edma.ll_rd_cnt = 8;
 		pcie_ep->pci.edma.mf = EDMA_MF_HDMA_NATIVE;
+		pcie_ep->pci.edma.ch_space_sz = pcie_ep->cfg->ch_space_sz;
 	}
 
 	platform_set_drvdata(pdev, pcie_ep);
@@ -995,7 +999,16 @@ static const struct qcom_pcie_ep_cfg cfg_1_34_0_fw_managed = {
 	.firmware_managed = true,
 };
 
+static const struct qcom_pcie_ep_cfg cfg_nord = {
+	.hdma_support = true,
+	.override_no_snoop = true,
+	.disable_mhi_ram_parity_check = true,
+	.epc_features = &qcom_pcie_epc_features_msix,
+	.ch_space_sz = SZ_4K,
+};
+
 static const struct of_device_id qcom_pcie_ep_match[] = {
+	{ .compatible = "qcom,nord-pcie-ep", .data = &cfg_nord},
 	{ .compatible = "qcom,sa8255p-pcie-ep", .data = &cfg_1_34_0_fw_managed},
 	{ .compatible = "qcom,sa8775p-pcie-ep", .data = &cfg_1_34_0},
 	{ .compatible = "qcom,sdx55-pcie-ep", },

-- 
2.34.1

