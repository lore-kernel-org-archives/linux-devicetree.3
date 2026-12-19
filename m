Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644138;
	b=R10Zq1p/npOtOTKdQgV1c+bRMtTjK+DY8q6Q6adDja2o025s7gmVevW86OizNEempIy0
	 g5LSx5WwBHhZM5P6gL57UzRk1hwnvey0s6ldq59BXlGdcLdulLWw93iYDgxrWsKULMkFX
	 Zv2YTjmaUbmZ5DiF3ZNUhSDeAGCicpV9HrrXOW/ww2HtrXzk55ksfpA/UGUG8CYriK69x
	 0Q6WCt2eXkgXCX3pmJ1y+vaGKO46unQnH9V1Pf9xkqJ/4ZOQuhGmZz9yLwAO8I30R+qtP
	 9LwXxLvTKxPc8MZLwPwF3neDwOXsmGqcvdYDVyTbmanG/MISws6codvzxzgI16RRDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
	b=Y8iqtfZh6IML83n7BfsMvkUKbzXKF6L5EPQClA6ZtdNB4+4fHazsE9nLsf0A5IlHABgi
	 dnvbeUtl0WIvx/tkZgQkyGn/3yrTUwNlqrpszi/ncgMTDAJHMxloGLaYAsM2OO0C9cQkM
	 qrRjPdO8lHuzk4fMd0jkJyqONXdybGhNjhLG/f5yiBvdAk1xaj5ioLqbjnU7JGC+x3l30
	 RGzSxp22rdulZsPyS6F/sndQh4t+2dFALdGpglQIy86FHPlLNrdlwsQOzI+EWUbIYiTgp
	 Km+cmXI6vPkxogS3jeVtj33GmeMo9jU0GBMoAS0b6Eolg1dOl83HdZVNKJmw3vjDb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlH0bLwY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C213F606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C213F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlH0bLwY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRIfH1129871
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=; b=FyuMMIBUv08AsHoK
	rc0PjiMwQiINb2lzdly6g4dx/o0Y9siOm96qElBVoR1U3mM0W1aVhR2x1l+8XJYv
	/8lInkOReXt2doQMePqRY7Ee418Dmu/N9Zh3RPfL/uTIPwc8uZ8cLAK10x7EX7y6
	w015fGb7InnwGlYhEnIH6dM0zg7w8iNIOqyDtqed+JlTCRDA+P0ihCG/PqANg/sy
	j/A3GPy0rsNPC4EFkiucALGvLEvqinbpRaReLQ1rwJMUYxsYBjvPiUXVy+4v9maH
	4GJeyGzQJlKgKoq9mpB3YBFMqkpN4z+UoItoPpAGL5KwHwwfGT+x8GivA4CLRo4j
	UNKUQQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0r0x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:36 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1799429a12.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644136; x=1798248936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=FlH0bLwY6e05Ivd5kGKfjNQOCYtR+sGVXoSVMfsDGvNpKdPoEpg2t/5H3FKVYheTOR
         DYKvYPlisTZ1B7XsMw3F1NZMV8b57CdRpxaMakIzR0qUE5GAYfTE3cjfRv2tzj81PoZn
         yOQZZ/lQZxU2DVlEYF7I6VWJAQGChvdg6DDPtHhGNYFhJyhnJgZ3f8fshkGbSr7rtdkD
         CUqXWdECQd1PlQYcDqNGF1CZia/c35fsBv4oijjm4ZOB5DREFsdJsFxqb5aup6y0UI5i
         tDh2wM72XLhcyfx6xRsk8jWvxB6UQPJ5GnzE0uYvgUcI5eUKo7mkJJ56En5rKjLSnaqX
         kzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644136; x=1798248936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=BLDAwpZfsn1pQXnmv60S8yWeCn10bSwut1MD5olD7FAQeCgM9XtaG19qmixO52Ilgu
         3WQmQ/eNzXN/Awlx+6UGh9ebi8b9L1O9xt2aSbN5B3N52iyv7MCbRSelXoRvM9Qs9roQ
         42/VUP05XM/5467y+B9/LpBlLx5EHM0W5pvEreNYkDjUPBTmVCISb9w/bVxVXviglun8
         3/r6w3kj0OIo8oW0YzOwz/rrE/5LYd2GyCCQIED97kPw4FnrvYGo5bBsNOw9Z+c6y7LT
         kTC9JWENe3cV0PWQIk83yx6r1zSUQcAbGJiws8nabveVMwq7TKjjoIjs9sRT2zI4R2t2
         o/Gw==
X-Forwarded-Encrypted: i=1; AL+hErHH93rBUqWw1c5dfwUHa01g9lHiqv9o6BVVcmvZmQvhK4UgAc5vWJkj3monaTjTc0XXx7d57HlvrFpe@vger.kernel.org
X-Gm-Message-State: AB4q+uF9oglz9pQncYKh/JF8arWiF+zrjSGOYUCQ1cASdDW2sp9awYi/
	rQqMBplLv3lsjTWeZva5wMDfxW2SCH3j4V76bv2Hf5JDRB7H5VTOrMKmDy4zpENLaNj44T70NVb
	8Fow/rgAr7gB9wXNGaLSUZhvYwaYxZABk+de+6rml6hEAU6DkLfeucAa2DXMrZia8
X-Gm-Gg: AZFdTZeSU/tLuovq9pSty0mTc3H2CNzN49nmQyUXql6FS5IFKvGiswJUXIUf/H7oHIf
	fnqwweGBaQjllkIrnT+qqsSyX5oq3nCXkYz41ogL2gCYDCb4tJCf5ZhYnXdY9r0UZS6C3XUp1z6
	o/DEymWwiPI96FlGWQQSOfnxczbuM4fS07p7BYb301+kXX0DEgNHb5h0SPuhXk1kA1vT82HReAY
	yCldNUrg5bTIuHOn26lyNMy7DylOuireqtjbHZ2ea4MbmwydjTysZ4cJXKgH9FYbrUbZycvQC4y
	y+VvMSdvJTVX4d3B0U3tsXZV9EdVPXsJ4cMdA6Kmg9vhF+mpSc3XSVsQOZtu6Zs/DxnIgXGAVRP
	0HlaZ3mf800LxvrwZ4ayEx1clY6dwSe0IQxqmFTjHCcQHyCM/5HjTNz9zGnkNIrYu6/QE+uYAcC
	UYiA0Qm7dS4tc/ZspnC4U=
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212614637.22.1797644136313;
        Fri, 18 Dec 2026 17:35:36 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212593637.22.1797644135843;
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:43 +0530
Subject: [PATCH v2 07/13] phy: qcom: qmp-pcie: Add PCIe endpoint mode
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
Message-Id: <20261219-nord_ep-v2-7-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3292;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=52DEYufilcetmGPQg9Wd6e+ZAnJ+pWP+5tEDcbdtlHI=;
 b=c2p1MvRXcBLoC1T8rndBWQmr3qnxUH+aRfBnacrVlbt2YqcGWlRa4/TnEvILJoG3OOl0uc7Ud
 JLMAsC2hTWgByG0At/VazSM7B5z1rcxcBzS8ewKvwif4VyXAwRj8RsM
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25df69 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=6UplpfP5sh12OrJsvicA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: 3KqdkgtmdsKWu2jj6I70iksfIRCme6QE
X-Proofpoint-ORIG-GUID: 3KqdkgtmdsKWu2jj6I70iksfIRCme6QE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXzpM2v0Wg+WBk
 EcfYkP5IZIKdJwG4aMj43cwOOF+J3cCnNAr471MGQt6iSFHMtaMRVFqdLNe/h6U2j8mElWUmpSr
 n+/A1uEALgMqIGTLJzPMYRazFEQWDXP1/jcvnW98fMSfe4Fy+qhk4psdDrayifcg6AdTdvCt2DE
 wrKgc3DK9YI87YppxHh/Ewu2CRK+Z03tut7FuvZ1JhBg+XloVg2ahQZYcLC4gbcCuI9C1pcGTib
 aYwJqLQVZiH3JTKRsCzi6JKbieQgaPWLkcfQaMSfLMWxq0rp9Fjsvz/MycazwqiR7/mMm3VBRrM
 fRtU+P/vo4vl7WQSOnaNe7JcY9oz/ChRK7PJgpzUkANQp14ysnGF9fUgpfKUhvCsYLfNq4cq2SB
 my6Jnh6Az9qMj6ywVow++/lgfhJZoa8vwR1S4zOR3pwYGajeQt4G8Rg/57SSSteRoqVfBoGMCSY
 duNBUam0zYnkvx+eWnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXwslPN/8o2NVF
 JpuxAffRJrwADlSAl2Kjjp3s5iWGd0h6jAajHScsRDeiyyYWPZT3L7FAdL8dXA8hTcyNDy0flig
 ejitrPuGWPhYNSV5QjJfE8Hq4GKbYlA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

The register initialization sequence differs slightly between root complex
and endpoint mode. Add a .set_mode() op that records the endpoint-mode
init tables to apply, and an optional per-config tbls_ep delta that is
applied as a second qmp_configure() pass over the pll_common/txrxz/pcs
blocks when the PHY was put into endpoint mode before power-on.

Configs that do not provide tbls_ep are unaffected and continue to program
only the root-complex tables.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..72a4f1e5f10e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -13,6 +13,7 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/pcie.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -89,6 +90,7 @@ struct qmp_phy_cfg_tbls {
 struct qmp_phy_cfg {
 	const struct qmp_pcie_offsets *offsets;
 	const struct qmp_phy_cfg_tbls tbls;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 	const struct qmp_phy_init_tbl * const *pll_tbls;
 	const int *pll_nums;
 	bool port_split;
@@ -121,6 +123,7 @@ struct qmp_pcie {
 	struct reset_control_bulk_data *nocsr_resets;
 	struct regulator_bulk_data *vregs;
 	struct device **pd_devs;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 };
 
 struct qmp_pcie_multiphy {
@@ -930,6 +933,7 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct qmp_pcie_offsets *offs = cfg->offsets;
 	const struct qmp_phy_cfg_tbls *tbls = &cfg->tbls;
+	const struct qmp_phy_cfg_tbls *ep_tbls = qmp->tbls_ep;
 	int i;
 
 	for (i = 0; i < cfg->num_regs; i++) {
@@ -957,6 +961,15 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 		qmp_configure(qmp->dev, port + offs->pcs_lanez,
 			      tbls->pcs_lanez, tbls->pcs_lanez_num);
 
+		if (ep_tbls) {
+			qmp_configure(qmp->dev, port + offs->pll,
+				      ep_tbls->pll_common, ep_tbls->pll_common_num);
+			qmp_configure(qmp->dev, port + offs->txrxz,
+				      ep_tbls->txrxz, ep_tbls->txrxz_num);
+			qmp_configure(qmp->dev, port + offs->pcs,
+				      ep_tbls->pcs, ep_tbls->pcs_num);
+		}
+
 		if (cfg->port_split)
 			qmp_configure(qmp->dev, port + offs->txrxz,
 				      tbls->port_split_post_cfg, tbls->port_split_post_cfg_num);
@@ -1179,9 +1192,22 @@ static int qmp_pcie_disable(struct phy *phy)
 	return qmp_pcie_exit(phy);
 }
 
+static int qmp_pcie_set_mode(struct phy *phy, enum phy_mode mode, int submode)
+{
+	struct qmp_pcie *qmp = phy_get_drvdata(phy);
+
+	if (mode != PHY_MODE_PCIE)
+		return -EINVAL;
+
+	qmp->tbls_ep = submode == PHY_MODE_PCIE_EP ? qmp->cfg->tbls_ep : NULL;
+
+	return 0;
+}
+
 static const struct phy_ops qmp_pcie_phy_ops = {
 	.power_on	= qmp_pcie_enable,
 	.power_off	= qmp_pcie_disable,
+	.set_mode	= qmp_pcie_set_mode,
 	.owner		= THIS_MODULE,
 };
 

-- 
2.34.1

