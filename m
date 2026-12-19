Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644125;
	b=Su4Jm4f50/5n8pSO2Oj1m83gMx0Ad58Fegpd6QM2AsfhXw6hJ6gHP5f5O2cG7C4etH2w
	 IADtvJWxKOdaIEwsw2+m97M1IFq9/tbNdTuN1yp9G3s4pGgrJuzOFCqbC0Ibpr+Kj4dkc
	 QjfU8RXAa6Hvbzga/1tjcmU3FqORB2w94eGHYIDCrTvHnQgYt9dHuqZVm0o2hQVm1Qtmu
	 8vrxYZ4B1Os5qK/uT3XEoANruF7YcON7p9uAqwkOhv+X4YPQeRbO19BmoO3pYNjjftOy4
	 JufHDqVyBPuudWU9sXyae6QhXwhW17m1a2zKhLynLtyWJEzgsbzy5sIgD1B7abBoEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
	b=kjYd1WoxZ6bjBSLPNpxbxE74L8UE9Kwr897pY4Jk2sorLywxcoyud7b/RyPHdcfvxk3K
	 sv/Ocx1Ln9F5KNTNCeI2C1tbRtDLK0UqGOtCGLq1kZWqLmqqX/woPgFLpgV6K7J6DCB9O
	 wtJdmjc++idhHSREtgzJGv1vzeWVYVDBk79WvD7Q/UF2F12MJv5cEvpO++daMexFh7IPV
	 F4NXtEg7kT4WQyet5TfXoaTV/czl3i4S/af826bwLhC7v9wIFw4bSNP7KZPwqXsy9GtFh
	 4nKvVp5kxUprIrG62BQ+iO3dEHFqmHeKnEWbjUYPosEO+J0BMgY9VHPS/gt39K+K/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEc55AXg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B50C606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B50C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEc55AXg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRccp3119755
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=; b=e2TlyQsUbzpOZsc3
	HfdILuL4wmQkqhL+7/2nATrwncQFjl8OGpx8ifeA4si5QhlTBd2eTZpszrIXKahl
	t/TTWLxHAyzQUtX0ji/V+iDGsZiOA/ZK2pGSmYoITgHRcbt/fY54FPOXwihrA+vR
	x7EZzv+YoNC2YPAMBOSO9DCTY73lJv8QGL1P9jghVcw94nU2SPn+0c3O6LFY2ddH
	eUhS+UhHqggQ4WuXWKv/znLaPN//ynFvnZTcJ3Srme7LuptKNzY/ijlgy9G7GB62
	UO3PCH6+p17IR019SqhAQ8AeVDXpoKMLuW32V8G03bHPmoh/zKw+PSBB+wkah2eC
	EGqDUw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:23 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so2276372a12.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644123; x=1798248923; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=aEc55AXgaE3vr5QKwqWtnUXq+EGXjWU0HyHj3fxwIuQlbAR/DgyrelSuUfFLeKYO+d
         OW5Fn2SnNhNGnXdzvOFRRwuTgahf1Z8Y430AlXFPtSgFOSd1RnNNbyKURk4z06DhAhQX
         cZwTNddg7+qV3lunlbtkAm4cGuXYNJ4hwnQ5UJohLtLIGYvGLhnC2SdoOT2dYePvVuu/
         7/RwObERR6w7QhXtOL05EemMctzCEorIRRKh1O8E9hlXdSmmai1+HlLa4UWXd22JDEv4
         uWcBvshVEmKz63CIadspTQTg8GcOg00m006D8hoHzu2aR25jnnQCmkIRlpq4SsMLSJ9r
         odwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644123; x=1798248923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=kB8RhMrNjDzheSRYznZEJfU3ZGfFccKlc9xdfgsWb0Xt/xuUwqsBcTS0AuPratuXrv
         AYWoMVgvIVesH3Bg+TU6ywVoZq6A7yB/nQl6hZvicm9Se2pDXU2VtLCKXgoefKQBHrux
         SR6UxHcw67U2XmfY9CCrxM9PcQh4PkeizkNe2fq/+Y5pDfw5Xtdzt/V7CQukrUzUP4CC
         sIi7J7Btq64m4omkpy+pZ87xw14EIEh1lDIV5UhOnDrnalaVKaS++NVUvxliFM5jOTC3
         xJO/+1H7xHDcDcjQdfX1Jo0OFGdw+4Havnwo4hXeRcCshjh/8m6htgSLZM7CtyRlHrve
         G8EA==
X-Forwarded-Encrypted: i=1; AL+hErEce/31ObNDcd23ApUS9TZS/+13lQnkwQenAM8HzlSbJLRi28+oR+3Cht5t/9nqGWjtcDcQMuceYs/p@vger.kernel.org
X-Gm-Message-State: AB4q+uFWACY5E8m1BThA7zYlJVOVQZ1qhebaZEtRpMJkfN325AEyUb5n
	TK4/w1BiacusqLIU8KXksJrh0cGTLXjGpUlPcgQy2k3+8NDaW3R2iwt+GeVEJpnR48Y5pyliH9r
	ZRWNfcg0xkmwqdfwogvYD10vvohO8TNgl/7ISPQMQ3qsub9alLxNyGXP/ablEsDnK
X-Gm-Gg: AZFdTZc7zruCU6rxsOK222/fz2uXGufTTjy8/3oIAkBA1NfVM5l9vOgjBAprx/0DytA
	BalgGSjqHR4WrLl79jmpXjWgjfMKFgP601q88UYZvLE51H+2pxo3J6v1fResQMFkc36id9HvvI8
	Tmy+PtmgqwFj3mbROP5+oWZP/reucPyzJ2ComsowlTS2VX5QvmNuwIva+iCKMRh83zH8X+Vg7ri
	F5Hh3o7Uu7NCa3HXbDIy7zkvLFIRVUru/MMHR4Tj3GSiesR6XZEwQkOjZY1A+GbuWX8lSXSvuBC
	XNtt02ysTYFU+vt0Swb2zcNxEdM5LPzlgG5HVqpgvVDmkOBMBf/mMiR67dMFubeQICClZZBYk6J
	ZW6aJa9/fCEDF1lwf/fMm7oiI0YWATs1RVuieMzB7AaqVEB1e+zDhVuUZQvlL59XSZELDUYTpQR
	/XZ1RKlhsr/nYoDEmc094=
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162425637.37.1797644123015;
        Fri, 18 Dec 2026 17:35:23 -0800 (PST)
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162381637.37.1797644122484;
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:41 +0530
Subject: [PATCH v2 05/13] PCI: epf-mhi: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-5-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5831;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=6EANcJ3VZ+1O22MzceNHwL1IgzNwTZFTf/2LqZv7q9M=;
 b=+ciHekBAGjqdrZovZ9GHALh3BvHwZOI6VhlmG04juZNIh1kUA8xnjfgSLRhBNFmAcPj2uvB8P
 Wof/Rybd0AXCpBE4zJDxYFHU1Q5dTnyM7L8bMzfFEBzC5hnRkO4BWq8
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: uwrtw2iQZzjSsnpnkuM5A6mZbBgYaqta
X-Proofpoint-GUID: uwrtw2iQZzjSsnpnkuM5A6mZbBgYaqta
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df5b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=HmmMj9HcjZtNFE-1y1IA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX5wn+em3l0Phq
 MdMs/lf+eliW03wwruE3Zb8dnluspRcYJ409T6rbeP0P7eQlaAtw4/KauB3sXOfDHng6S1A27cX
 pODkQlWuVSj23SJHl6DW6zg58QNaCC7pJerKtnPlZ6wh5Mm3p6qCMdoPPFARco/Cig2S8FRIbxU
 k/KPvisTFrnSlZ/7PyddMFvUldjxT71WLNwyUWOS6C5vYnGCqNbYQcfukYyZxZjK2KnzQU2q/OC
 WAfgba1vt3yPKtFjxy4mekesPfHWxDtS2YR2r4+4g476Li1CmAVkSLDsuXGWIz5jgXi0tA61j9t
 Zn/Stsw7UtDnVDs2IkWCp4YXcja9PJCgsuCoos4VRWa56/NepqRUSoyR5aoKOVxPIl12jOeyCJg
 2sN3IfkAxDcyg92Bu+tTDYFDDumz8zteFa8wTYNZ7c60D4UavcKf0+2nlbLEOMxt+1JeFGt3Ad2
 cetWZFKD3on1ySBtQzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX7ojruP9tgjWJ
 RqShzTF/NhSS2XITzhY0DgQI1WSepUvOSifHMXGd5FOGfPY5HS1XNOkA8WwLv8r+uGAaQDCdeox
 RNSkPOMusAaZPYRsdSo3VNHej8XU/TA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

Allow the MHI endpoint function to signal interrupts using MSI-X when the
endpoint controller supports it. On controllers whose epc_features
advertise msix_capable, obtain the MSI-X table region from the controller
via pci_epc_get_aux_resources() and program it into a dedicated BAR,
selectable per personality via info->msix_bar.

Fetch epc_features earlier in epc_init() so the MSI-X capability can be
checked before setting up the BARs. At interrupt time, select
PCI_IRQ_MSIX over PCI_IRQ_MSI based on whether MSI-X has been enabled by
the host.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 70 ++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 52cfffcfd5ca..351b7b5315fe 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -34,6 +34,7 @@ struct pci_epf_mhi_ep_info {
 	const struct mhi_ep_cntrl_config *config;
 	struct pci_epf_header *epf_header;
 	enum pci_barno bar_num;
+	enum pci_barno msix_bar;
 	u32 epf_flags;
 	u32 msi_count;
 	u32 mru;
@@ -230,12 +231,17 @@ static void pci_epf_mhi_raise_irq(struct mhi_ep_cntrl *mhi_cntrl, u32 vector)
 	struct pci_epf_mhi *epf_mhi = to_epf_mhi(mhi_cntrl);
 	struct pci_epf *epf = epf_mhi->epf;
 	struct pci_epc *epc = epf->epc;
+	unsigned int type = PCI_IRQ_MSI;
+
+	if (epf_mhi->epc_features->msix_capable &&
+	    pci_epc_get_msix(epc, epf->func_no, epf->vfunc_no) > 0)
+		type = PCI_IRQ_MSIX;
 
 	/*
 	 * MHI supplies 0 based MSI vectors but the API expects the vector
 	 * number to start from 1, so we need to increment the vector by 1.
 	 */
-	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, PCI_IRQ_MSI,
+	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, type,
 			  vector + 1);
 }
 
@@ -714,11 +720,63 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 {
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
 	struct pci_epc *epc = epf->epc;
 	struct device *dev = &epf->dev;
 	int ret;
 
+	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
+	if (!epf_mhi->epc_features)
+		return -ENODATA;
+
+	if (epf_mhi->epc_features->msix_capable) {
+		struct pci_epc_aux_resource *aux;
+		phys_addr_t msix_phys = 0;
+		resource_size_t msix_size = 0;
+		int naux, i;
+
+		naux = pci_epc_get_aux_resources_count(epc, epf->func_no,
+						       epf->vfunc_no);
+		if (naux > 0) {
+			aux = kcalloc(naux, sizeof(*aux), GFP_KERNEL);
+			if (!aux)
+				return -ENOMEM;
+
+			ret = pci_epc_get_aux_resources(epc, epf->func_no,
+							epf->vfunc_no, aux, naux);
+			for (i = 0; !ret && i < naux; i++) {
+				if (aux[i].type == PCI_EPC_AUX_MSIX_TABLE) {
+					msix_phys = aux[i].phys_addr;
+					msix_size = aux[i].size;
+				}
+			}
+			kfree(aux);
+		}
+
+		if (!msix_phys) {
+			dev_err(dev, "No MSI-X table region provided by the controller\n");
+			return -EINVAL;
+		}
+
+		msix_bar->phys_addr = msix_phys;
+		msix_bar->size = msix_size;
+		msix_bar->barno = info->msix_bar;
+		msix_bar->flags = info->epf_flags;
+		ret = pci_epc_set_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X BAR: %d\n", ret);
+			return ret;
+		}
+
+		ret = pci_epc_set_msix(epc, epf->func_no, epf->vfunc_no,
+				       info->msi_count, info->msix_bar, 0);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X configuration: %d\n", ret);
+			return ret;
+		}
+	}
+
 	epf_bar->phys_addr = epf_mhi->mmio_phys;
 	epf_bar->size = epf_mhi->mmio_size;
 	epf_bar->barno = info->bar_num;
@@ -743,10 +801,6 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 		return ret;
 	}
 
-	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
-	if (!epf_mhi->epc_features)
-		return -ENODATA;
-
 	if (info->flags & MHI_EPF_USE_DMA) {
 		ret = pci_epf_mhi_dma_init(epf_mhi);
 		if (ret) {
@@ -763,6 +817,7 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -773,6 +828,8 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 		mhi_ep_unregister_controller(mhi_cntrl);
 	}
 
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 
@@ -896,6 +953,7 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -912,6 +970,8 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	}
 
 	iounmap(epf_mhi->mmio);
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 

-- 
2.34.1

