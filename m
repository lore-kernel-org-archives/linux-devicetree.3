Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644166;
	b=ADAqx4YM0Ago9+vHr+F15XrgGigTIuYBf94lU0VnT4YHiS/fY44zizOlt7FsEBVxceUa
	 pjGejJMkspocqWUh3JJhUFw2MXW9cu7AhYX3AVI98InmTXsYEyV6vl1sx1BwSl0JFczS/
	 z+t9KLW5xu3qArTqAsRLZfLM6OT2rhkHW+hHMTClsF7LfnkmWY7ejSeUQwL48pPB4HpRq
	 XkxqcDYQbTVjMQJb3Z4QfhN4DH5HFun99D8Wmdf6r3js6l6lCKJMQZGF8ES0s2hNnIGfZ
	 mNf9YFwGPJzNP215aDQR1R0864lyQ+teWdD7n2aRmDCHOGs++jM+xxHKjZkd7ipWMqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
	b=zbKskMYMKytr5PXnlw6XCr/DljTiBN+FLgELoRaUClfH0DKhpinmvbuG5bjoUN/3GLGC
	 Cf1gKchmc7MR9yTOIWCxTKnBIpRx8pArePwDTHqS2fPv8ETOmFxUcF2+okoqiIcuDakpV
	 Nqk6bK+p6yNvGRHYNCYanfgXbemkbKSFSbnmJfpWouf2RZ65RIpsaBHT+4UVHQFwjgC19
	 RZGGu4cZ/ru1wv95OkR9pPE+KFOk6Eaoe92iMbOWDQxaL4Get/orNMrjXEUkcjriN/IYT
	 3CxZ1Sx19zQdxk19+xWJ1iGoPMp1TjEfW7YnTU1ssRV3WOMYnnZzQgNYlRt/F3i//kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Weje2jfC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85134606A32E
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85134606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Weje2jfC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0Jd831308996
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:36:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=; b=LEZQGBvfhYnvWder
	sjFcZm1Jtrz3bXMog9mJgY6FXi8xHQfIzb/XXy72RpGjzRK+AcdPO9VpvwxChis9
	eh3OZzLNU0N8REoS0riyhffvvuuiHQLvjzXY0e1Ixr/D1CsTAi5XcTI8CGapPmrJ
	dNL2hVpQgxP7t6UPpFR7NPoEif4TOYHPNhta7DqX2ee0fU9TSZXIxuFtirdsW9vP
	jSHwhDEiuJ2pqUCg5lJTMyCwU6IC+74pXx+iIxT+rjPR43dEpZKPbOO40LmsnfU4
	0Y3S1Lnq6SM3eylZ4DH9FzM6PVxqqvihf2nYTF1fhL7gB3qwUwRPXHifnKtT5XLC
	3p/6nw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr5bk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:36:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso921885a12.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644164; x=1798248964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=Weje2jfC9RBR9TPeU/di/FsNJ2G2EaolhIVJfDoV7d6WJZR83VodItLyQvLdVfzYUj
         M4lRnWzTboP8SB5WQjYAF3vaPni55HGb1x68Mpxn1lYuE22ovkosDJdYHWrZE/Bmv2QS
         n7AoMpkgYjdKqRIN59rqdEbya+m997ZyM6QQ6X2WmjBE5/FrrfgRJ1VedvSd0ERzCJul
         NgycA3ows2pqseC/7BuTtn5MYLsasSSys9MRfmwVmsKKoRJDeIZCMB1HZuOOiRxUGROn
         yTGqZ+WMUsmH0510PxDug4ONRBuoxpCpbT/Le4Gd6vRGYJO7tcLGMICejP07TCG0WbUZ
         iZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644164; x=1798248964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=OPTBB1N9ON8rbvx8huTR8oVpF8b6Mfb8TBA5d/h6AlgPDGkQ+AHVFLsUC/Z1zOhgal
         5c593mrG7purx2ZEa3YTKB7XXNw73qoUi1vzqidwV7H/QSr49JKFYdkiFo/FDXagZOJ2
         hQgutTVpkgBY4aoLRfn3HzrXt3C9sat2RMIwgMNXcfUFx9d7EjS7aMb6B1W00DrNf4Tr
         +yB69I0OsNCB+2q7PMBhJPrkalSbEZWE8KKGsEsU6LFnkGAOBeo25ys31pk2RKjGl8aB
         QBs2U8gSAK5N8mUAlvAGV+KiILOnNFC4iZkNs5WTfXsLEV1pVLYJ3YyrEp73XvNkxV7+
         HW/w==
X-Forwarded-Encrypted: i=1; AL+hErGHULEhgNZeUlBrz6qoyHdy4zZpZFOQzucou9crB4E6Ll62bHYzjrelPUC+qedLnbLUKonXGIJMQPax@vger.kernel.org
X-Gm-Message-State: AB4q+uFE7V7MKY/2WLIf+1CNCrTEL9OuFR+2cW+/6x2tFFpQDSqpHgyw
	IF8I4r+tD7/sFhGDvWlWI1bjVV3Zjf8W5R2dHY0BvAOaS+xHFLAvGbQzRO9fKO70UzvBI7zbXHw
	t4zezmb50ldrB+1pFxbPzywa2Qh9Sk7pTKfqcfTWnlxp11Zy56Wyo5CQqu/eSxcVP
X-Gm-Gg: AZFdTZeAwI+3IT3CnPxbIrnjSuwyTPxSA45kqI9FszceUEAFMFriRl8YxnB80JrabA6
	TcnjhxLqPwEllk9HjVRqzBxuO598RVvNctoEekBcmTFJ2gSashoTV71xBrKvFo83FNkWCcLj7fK
	4KHl4j1pCErvWjpvzvqCd83wX2fQatbEUgeYddT/l/H1J98uziin1vkHrIbUKUUFW8pCqXNI8ZO
	wDkEusKpolAaKcSdNDieUDL413yOu9Xw64KZpV6pGrHLD143eRtlMZKYA5KwoUCiusT3u8Ox7iD
	amARIoP0Q5gu/SQjBIV3cWLxRb5Um60I4OPK6BSgTQq9HUdM8hWeO62oqnuysGeVjud09Z1aqDr
	khx3c9OAKf7osI47v//6IFSa3LEb2nBZuAg7wvYtILIRpaJE2TjRD6GkaeYYnBHsMQVl64RHI7x
	akI1UFEZAaBYfKg6b+MgI=
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355554637.0.1797644163572;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355540637.0.1797644163079;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:47 +0530
Subject: [PATCH v2 11/13] PCI: epf-mhi: Add Nord endpoint support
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
Message-Id: <20261219-nord_ep-v2-11-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=Ci7R0f2QMi+3pLashsiEDyLrGds6Vsiq95aYnTndp2A=;
 b=WvmWyFSdADCWQP+A5C0NT1MYOa2s1BKHkO1lhxjZymTYcl2gwlDhv4rjsSQHvDsrfmSys9uwH
 W3MDkqd1QSlDaqaglHMh5o40g+r9z7b0QWYF+KJfxqneeIplBuA44Ur
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df84 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: TSmdhWWSPUgu3VysBSBQSwUyBiszVZHa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXxgZRfWUVsbc3
 IyUxf70o0LH9zkAuOrdW0FzF8i8DQqTkG9otK8U+b+7AxNF9SvI1LCEQINOvscCPetCq9hqS1oL
 pHXGulpfP0+bWwssejBv67CFhUTrWs7JlxeOzJMTwYQiL45bHbEUe0f005l4VHhwrxEI8oKg9OA
 uowZny7nuzOmvFgIbF9bf+zf5EFFZXe3s9dhXgtBpYn84dhWxm8vIaNyZHkailk6GMWh95c4nzt
 FbuD5fKt6yMAqLbC5IOZ+tKVcdfY0NJ3W1nZmPRwbrT7o9HZLaiI1E/7kURrY974eyq86Mu4yU5
 MadpjKj/NDwz4sYDB4KerA7opgaQE+jpYQiqxMMhWWW2VpYKi5YMcDnbmsomMnpBVhzTIlbG2+X
 Ph4nXIAVijZTt1VYoDmeH+ZJXP95+Vbh9fyOTtZNWLF5/Q6c8Dfz9XOAqkAE9HBwpLxfw5Zse+O
 2je+VFRBFKqrvuAaF/A==
X-Proofpoint-ORIG-GUID: TSmdhWWSPUgu3VysBSBQSwUyBiszVZHa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXwG69aS0ZFDBE
 NI0P8UqFYqscbzoeH2VPZLlviJylL4uQC+CXVDg0DGKQPHYziQo1XQ9dwFxI+RKngcUn7q9ERZC
 2fiUH5OhxIRy08CMk3QhebBv1LcPTsQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add the pci_epf_mhi_nord endpoint function info for the Nord platform. It
uses the v1 MHI config with the MHI MMIO on BAR_1 and the MSI-X table on
BAR_0, 32 MSI vectors, eDMA, and a Qualcomm vendor/device ID.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 351b7b5315fe..e8491ddf3823 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -141,6 +141,24 @@ static const struct pci_epf_mhi_ep_info sa8775p_info = {
 	.flags = MHI_EPF_USE_DMA,
 };
 
+static struct pci_epf_header nord_header = {
+	.vendorid = PCI_VENDOR_ID_QCOM,
+	.deviceid = 0x0142,
+	.baseclass_code = PCI_CLASS_OTHERS,
+	.interrupt_pin = PCI_INTERRUPT_INTA,
+};
+
+static const struct pci_epf_mhi_ep_info nord_info = {
+	.config = &mhi_v1_config,
+	.epf_header = &nord_header,
+	.bar_num = BAR_1,
+	.msix_bar = BAR_0,
+	.epf_flags = PCI_BASE_ADDRESS_MEM_TYPE_32,
+	.msi_count = 32,
+	.mru = 0x8000,
+	.flags = MHI_EPF_USE_DMA,
+};
+
 struct pci_epf_mhi {
 	const struct pci_epc_features *epc_features;
 	const struct pci_epf_mhi_ep_info *info;
@@ -1009,6 +1027,7 @@ static int pci_epf_mhi_probe(struct pci_epf *epf,
 }
 
 static const struct pci_epf_device_id pci_epf_mhi_ids[] = {
+	{ .name = "pci_epf_mhi_nord", .driver_data = (kernel_ulong_t)&nord_info },
 	{ .name = "pci_epf_mhi_sa8775p", .driver_data = (kernel_ulong_t)&sa8775p_info },
 	{ .name = "pci_epf_mhi_sdx55", .driver_data = (kernel_ulong_t)&sdx55_info },
 	{ .name = "pci_epf_mhi_sm8450", .driver_data = (kernel_ulong_t)&sm8450_info },

-- 
2.34.1

