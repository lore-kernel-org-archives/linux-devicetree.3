Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644118;
	b=Qqhqly3i6S8dSFd6CyYA/YXljXR+Sb63PejKV01fjrCxTFTNTOAFfmcoYsFsjPwfkRZL
	 1CdDkKExjwePIQmMYx5myG+mTZfPrMkD2ZuGLeeKT3aWeFjaAbYEJjT6x9vof9s2ZHPAx
	 9wvxxW7Vyuc3pMURyxoWV4BGtYkMoj2VsDfOaXUWvd/hlN1IZgCEUiPhZvTbTfcuOaS9M
	 RXiJmzcVux+I4+ZwfHaiYh/6knhXh0DqPZQgO6QuERZ0+S8qD/Ud4nxG5Jy/mbSFZ4Txr
	 T/az92KetAokDxssQAKIn3SSZ74USmwyX+YneG1ROeqi+kwHNnyr5IwZGC6WkIW3UKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
	b=Fx7TGpeXyERMaircpledZlHxx3facwldRHMn9oU2cYHBvr5dpxtPS6p8kEPvRy3SSkIL
	 bRGL3QMsv65SzL/9SNiwdBjMac7iidXvxawFt90QRsCbbB6clQ4RKjwuYpL6FclcPJOT3
	 VNiNlm8/ANilbzILEplcSEKiqxeBjj094O/dg4LuLei2SehPhDTV2xmAyPCIgfLXVySbn
	 vf/ZvCM61WhzF6f0mmkcrTQ8loxpG9tTE7UxQfQDOpTcJhcHaUF07wvPubpZcMBzOU/Bp
	 TXrdvaaIv33jJS/Wkfq7eEieDADu6byyDUBRc94Gek57JePTfqoSJJEjKX+D2vxan5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnnIFza+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF52606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF52606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnnIFza+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtGS862934
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=; b=Jsvy3D8p8EvR+Lts
	UOxSEIfySkM2hYRfiincu39eXjCjgVw5x5HNFfDHb6uYHaBXoNzLnZPcdvmM7sSh
	rhI8STo+RnXyKa92PKcmf8lwxN4FQNjBsP5JYLYG87wz8BvmvqcOC3ZdPb+fAZTE
	2rxDwhfA9bvNcm935fVxjrj2sQBg7nJeAj9C2vAu/9q4uCAIGQCdV4A67MBLuchN
	ZVb+ax7JfE7YqrDAF8e6nJZW1TxNjLcCqxPZ2rclIZGVQg0RZe7oW2hEOXBNLzqy
	G3GPD2azsPR3QN1/N572SqMfzTjG55vSFTr0qo+o/snpJAE2CIfaY2DE9aTI7U37
	ChyKcA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc45f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:17 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1578580a12.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644116; x=1798248916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=OnnIFza+x1Ss6a3or025Lz8Vijio/fFlpQQkuvWcuoOKuufgJjYNnkSkshppAn/5gu
         tAsdYFqbH8FpkKMDxa24ajznmFytvdLz/g8V2KbMTdyJSDjF5IkiU1WSccsztDxTEdi2
         vdvlFyIMc57JMuGM4zyEFaXz8d6LgFTMm6Yq+T4lXOLH03umoTqhdWl9967GXiWj+hui
         1lM/2MkCmn6dPYEbINiyVbhYyr4nzZVpfWgR0jacmVAvF/DmlraCjLx1INuUkpJ92X9W
         QbfQmf4+rTz4IBq0ekbFsGYjZTNx88bud8TbM+9WydW/2uDV4ikjAFm/4qUjXnewL6L+
         hOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644116; x=1798248916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=LvuZTzuj+nLWfnJtbEKfdKvr0Ub+OW4rgO1dm2fZJL3360Y6Q8FzKlxPh/ACrD3Djx
         yJ8ixOrzNlUL6i+Cim1x2jpc5Araox0MPOHIQVoik9FnSAvv+/OXUeViejFT+lui1AmD
         +rUYqYzUo5PTM/qBYMrX6CfMJSG0gBgKS5vxGEvb0kzyLMGWlUCCF3seroIBhDgscRC+
         10bxotNMPJqsUJ3E4eeWCM2/C2c2kdOopsa6LrXjHK7vMeq4Ad7NiEvU11HX6hqdiuqv
         aI1RxRzlYFN54w/Rbifhb/ygeZ8AWUWlQFlPVDIFipJYGrlfgHBpKeiC4nebU2Cr6bQS
         yr0Q==
X-Forwarded-Encrypted: i=1; AL+hErEiKvbr4MTIbiCn3LydcpFW/s9GKOnFeaRrjp1eGG04Lo1e74KObVJyJMhFDacsxnarZz3j+5F3Dtkx@vger.kernel.org
X-Gm-Message-State: AB4q+uFdcYelan9BPWgn74tshIqWSXuiSF5pjlP9PA8PNnOpbRg5E2eX
	dmhvHZdXsAu6wppvT1UjwFfOHacXXxfrp3axMpYxmL7ptDfDpAidsE2iTMvXgwPXDQMOCFNKKdD
	VnywZfgzNjvIiMQBRilZ281eB5f8inGHo+wsaIPq+57jVl1Pg0YSyLWbP/TMAqSyG
X-Gm-Gg: AZFdTZdLztJFeJrqVyepik2d25XHJY0hC2DCT3nzihPI+u11LNc2LZaiAX/tINEe1kH
	8jO/bvDQDay9uLgk5q9kapE9ZiQ9OWUs278SRomlx6K7U+G+u9n/Z6pxYfjZU2QXcAR9Wc+towD
	1Wn6XHsRojVYujLbThaXK4jSAZMN/tPrAEM40A9JzX7KMeVBeeA2WN2dpniiyo738ee6B6inkKr
	dLyvBPKHlEtW7Yo+0kT0xAx6JJ1SMGCs83VII88JEU11lgK9sxSLS06XrH5wL835tpU5THhJw2R
	DDBpyvT1aEqNm6a0c3vznvcpRWuFqwGpiBD19t1F1uxHTkR16pt+vnV3SrxpKn9gUg94THC2OiN
	GSfIbCLBZ8FgqPsOQIyhstuJh9wVD5EZSh3i5EJ+C0xZFVQ9BRx/Ie+rDoallp1NZvx4Qq+fwwd
	vhVJt9kNltW2kPaEqDUQ0=
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166374637.74.1797644116165;
        Fri, 18 Dec 2026 17:35:16 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166350637.74.1797644115692;
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:40 +0530
Subject: [PATCH v2 04/13] PCI: qcom-ep: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-4-1e2287dffd23@oss.qualcomm.com>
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
        Anvita T <anvita.t@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3573;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=95XHMGw8CzqUOL1m6mkjmo49ozisyg+bJjctZF+8KLQ=;
 b=qg65rB1wMg+lveN55T8bntIkbB5UNbgNhnzGMuDS1K0nm07/V5ixYYbd51csU5RpZEeXav6ED
 JhA3IuGNLG/Biv0FCO+CDZvS/JQ/DOEVBNtn3sTyWQLrrkc1ngN+qyE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: i5FLE3h1iDyoKDlDqHgkWqJgpOyLWhq9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXxJJBRA39EpKo
 EuqXNAy79Ooh8Od3oAM3Ln6+mRSEFHzfxhJXXluZp4VthGoOmAbyWQE0J4t/eNKidt11PtgFyfd
 puZ+7kQxLxwCmqYpi5MYuVKNsfBBGoA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXwIQQJaUt+VQ2
 6kqD/uBatQRkCf0xZNtWVokxzPwjDkyv6fl6JKkz/xd2CwPj6Hy1UtvygixpyT0oavTDby3TUBU
 W7bTACdikZYnb8Bk/R7PvcWDi87D57obPCZE864820g1Po58MKy0HMMH06muHGOvKRCGoDYJCjl
 WmY5DsIoViaY7qq6wvBgmJMZDosHAwERnB2rKJmpETUnpIRmioi5T83GvJ/ysUO+SBt4uB0SCC8
 GjxkbP5D8SC9kxp5wfNx19j2jVVHwX+YXBnVK5kPbUbS6GpcHZoYPJEtwxyUtA4KAEZx1dGWxW3
 EZRzDRLU0vUaW8RXAvkcVNy302X7Y1RF2F/pDYQY/YAPTLgB0SlPO77532C7LtQ5avGs0j9kHdF
 iOhHKIeIjFMYbdMOaJ3mp7PptNyAiG5HOiYnn5h8Wm7GUjipOe/UyH2bSN75y+GFyUmby0MQN6n
 Q+Ub5UqpAyKo4kOT9fw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25df55 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VkfZPzEoNDJlzTjSGh4A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: i5FLE3h1iDyoKDlDqHgkWqJgpOyLWhq9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

The controller can signal interrupts using MSI-X in addition to MSI.
Add an MSI-X-capable pci_epc_features variant and let a SoC config select
it through a new ->epc_features pointer returned from ->get_features().
Route PCI_IRQ_MSIX requests in ->raise_irq() to
dw_pcie_ep_raise_msix_irq_doorbell().

When the controller's device tree provides a "msix" region, record it in
struct dw_pcie_ep so it is advertised to the endpoint function through the
EPC auxiliary-resource API, rather than the function reaching into this
controller's platform device.

No functional change for existing SoCs, which leave ->epc_features unset.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index 2d7ddf8d173f..a95b86d08be7 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -170,12 +170,14 @@ enum qcom_pcie_ep_link_status {
  * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache snooping
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
+ * @epc_features: EPC features to advertise; NULL selects the default set
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
 	bool override_no_snoop;
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
+	const struct pci_epc_features *epc_features;
 };
 
 /**
@@ -611,6 +613,17 @@ static int qcom_pcie_ep_get_io_resources(struct platform_device *pdev,
 	if (IS_ERR(pcie_ep->mmio))
 		return PTR_ERR(pcie_ep->mmio);
 
+	/*
+	 * Optional MSI-X table region. When present, expose it to the endpoint
+	 * function via the EPC auxiliary-resource API instead of having the
+	 * function reach into this controller's platform device.
+	 */
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "msix");
+	if (res) {
+		pci->ep.msix_phys = res->start;
+		pci->ep.msix_size = resource_size(res);
+	}
+
 	syscon = of_parse_phandle(dev->of_node, "qcom,perst-regs", 0);
 	if (!syscon) {
 		dev_dbg(dev, "PERST separation not available\n");
@@ -806,6 +819,8 @@ static int qcom_pcie_ep_raise_irq(struct dw_pcie_ep *ep, u8 func_no,
 		return dw_pcie_ep_raise_intx_irq(ep, func_no);
 	case PCI_IRQ_MSI:
 		return dw_pcie_ep_raise_msi_irq(ep, func_no, interrupt_num);
+	case PCI_IRQ_MSIX:
+		return dw_pcie_ep_raise_msix_irq_doorbell(ep, func_no, interrupt_num);
 	default:
 		dev_err(pci->dev, "Unknown IRQ type\n");
 		return -EINVAL;
@@ -852,9 +867,25 @@ static const struct pci_epc_features qcom_pcie_epc_features = {
 	.bar[BAR_2] = { .only_64bit = true, },
 };
 
+static const struct pci_epc_features qcom_pcie_epc_features_msix = {
+	DWC_EPC_COMMON_FEATURES,
+	.linkup_notifier = true,
+	.msi_capable = true,
+	.msix_capable = true,
+	.align = SZ_4K,
+	.bar[BAR_0] = { .only_64bit = true, },
+	.bar[BAR_2] = { .only_64bit = true, },
+};
+
 static const struct pci_epc_features *
 qcom_pcie_epc_get_features(struct dw_pcie_ep *pci_ep)
 {
+	struct dw_pcie *pci = to_dw_pcie_from_ep(pci_ep);
+	struct qcom_pcie_ep *pcie_ep = to_pcie_ep(pci);
+
+	if (pcie_ep->cfg && pcie_ep->cfg->epc_features)
+		return pcie_ep->cfg->epc_features;
+
 	return &qcom_pcie_epc_features;
 }
 

-- 
2.34.1

