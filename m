Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360712;
	b=XF1SCx2lqP+X0rvhfSl9qCAvJqW2rHxbEktiSVnluJPsz0paJ7ba6PvmXh+1YOGlSgMK
	 dCJSDGoxNSjMTP7UJawypu2djjBC840Qvpq60i9oEh/O475Cp0hGs9u00OWuX49ZSX7Bo
	 7yDE8Z3yyVVJVBWZbftxSbVjuB0LDiX6cqb2xlBBGjVLQjteliuMwfywRCB7FOBFDooLD
	 M0owPHYi9c6kxLqhu4YYbAxRnLFnbDabxaFh9nnBWComazqnkV2DajeMazybeNq+DBbNr
	 TMtB30rAwlBrVJKA2XQqk3QpNil+YzN8gSZQkqpJxb7821kAWxDn8M93ubG0RoKhvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
	b=1/iW91M7hehUsstdmcjVurDv58rmKEv9OdOsvKPC2+c3x5ZWxkQrm96FZbQ2SugRHsTr
	 k2qsatTEwcMhmAWuW53UvJ1pzSuN9YTKlVNOa0BxPzwHgPaKDidHEv9WzKCozfn985bYJ
	 ijTKFEx5NPaARFiD+iKDV5N+LTklRM+67GYE5yVw7++68+lpa4yZFj1R5dsTIa0bAyvWt
	 CDjUOAEE0nvFXggI9yYCne1asXxEy9pNZCIHnvIoAk9zivXJ0x64zWtEx3HNpfUrfrIqE
	 xpVc67yZ70DmpWbbAZBRV4X71d4lkV48lM8kiMdzyTrWTCruv0CnlS/TLB41ZU2gbqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0D2606A685
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0D2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdnR3730647
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=; b=b3vCsuJEmI2+aajC
	ljVNjAC2GWM5vs0wC0urx6UTdyIjbkpuhzMxRTk8tMpHGB24uh0Ec1pJdLwgbLkA
	Cr7ARo3WqoMYR56DG5Pp1B91X9CsS+pinojgdF3AG4BrM3iylbuKucJHh3IczZUj
	jjdDB5ghx0cBzPYAYjqsvXP5G0D31UiNgslgek9sVnVGerIiSuPEg0jWI4RQ27Ru
	OEnc8GqWOucBDFPjHiW/MEBRJDr7rLHGfMIcj5OCT0ShNnth2HWjrQxlv1LgBvR9
	QucIr3KscbkNY8drQU5LqS24BLKd7rWj7mJCc2vpJhvMDtHMG5LEdBdZqyefUYqa
	N9SghQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:50 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso13633041cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360710; x=1797965510; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=EprRfkk3uC41Fn4HPS+ZBzvvrW9LzV+JaKJE8RPJIjMRCQBTloxe9NPHBeaPYIKcox
         X01/SWtn7FiR3MK8N2h59YK89jGukrrFaRdnljze/DmV/Dc3b6mvaQNbBX3l5KsKXF+z
         DhCRz/3Sdy6pMb4e8IRKx91LMXkq1rghvrhN5q0odekJmq9N1wDNsiUezuzAgo1cN51c
         EN2zlMw2A+4JEp5ulFBYoboOrDtEB/Qa4ziFAM407euWH410NmOmGhAoWWLwoXfRDKCv
         iQv1Cmyhvk/K4m6yMWoMrINkaykA5yPLzHjUtx62edIonrTsN96vbvpCUfNDBYRKflzE
         QvEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360710; x=1797965510;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=oJMSp8E82EpH+zh2ztEFYee+HBttj6PWDommYeOZmUmUeRGMBKJSb63tiIZIq4cJQT
         SGfMPLr4JnKuIGXh9fIcG/4xkSkHSwLdcyVZDXM7wOkoaC0qwxAyR/Bf6qX4s3GlOmqL
         XXwuKx/l+v9dDfwEh4+5Lln++9X2SmOHLzDM3R4rvSyJtfhqPvT7wk9p3N96/hvQr0VI
         7D77LnIIY7HKU1wKxpPXxKvTefBJb9IWiwZbqls3IGQktKOjazqCZV+HlVx5hzQzPl6t
         p6PYNzMHICb5GQbT9G5w6Luz9rMj2dyWxcWWx/lcrNckK1fES47AaE9nLYGfsUMWO40p
         EulA==
X-Forwarded-Encrypted: i=1; AL+hErG9MyhfCDGtseGu+9/kRRIiX9ZW00vYDucJ5x+GVP0rlD5oO3Peet1a0W1NZ5827vjKVd2km6Hc3djs@vger.kernel.org
X-Gm-Message-State: AB4q+uE5+vUw+W2CHamDllDVCjVIuAdC5YwgHXNGleBctfHikRpWIuoR
	bte166SabthT0Uvwd7FfXUyhbMRo/AdyK3MftmufNf5jw8eqZ5hf7qEB8imMhCmItKYL6UVeXhO
	augpPmt0hvfhowG93QpuXXKw715h9LlDn3ytDNybiJKQaLMb0o/oCa3h68YuTXQZC
X-Gm-Gg: AZFdTZd9gUwjyip0GU8yBIrXhmrOer7iDuhXufxHTv1Nfts3NMb811k8vNQcpmq22Wd
	5ihkFAW2HK2ZgL6kh+61vbBz1rQcZqJjxmdzj4s8qiBXgTUdoxmQS0bpLO/FUUOsPbDHC/XGsKa
	FPv6paGNm2Ot2MILLGxRFnVHWzQu2TXPAJQUfNDJhfyp7G82054wJXYo8m1bnFKY7zfp+IqARGo
	eBRyeqXh7WDZq9FkBuOFGZfZVVQ2ZGuNzOm363aohuv7y0ZJTz2baCCHJ+2fixQDXxPwg9j7xtQ
	THC8d8SQwDjez9o9xfzxqF9eQcHj83f7hgOgweINlE9mDUaJORhCms1xhYoninFObDB2ERBCWvt
	6LkZTvy87rYt6WZPNSfWWTmeBPxv99krEbvbYqw3FiXpEa9egNDheePqbccLsiNsEe1vcegkPr7
	m64S+49hbHetz2lWsEK4kQZ5dCm5M1cpELcCwOXkORAZ/s2BzsHVvv+vz4nNXNy+xnJYwDCM/K
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5797291cf.61.1797360709981;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5796621cf.61.1797360709449;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:39 +0200
Subject: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T3Q4UzrBWATEwGqI/fNhi7I7WbtxK2ZrYcEfdqEhk6M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8KdsVewaJncqGXSx/ZPegOhPH9uGCFEmOF
 +Kz6B/QI1KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1T2aB/43sB0U/KcSkV5VtvrhNjX+KO71WpzTFWUayI8FVgWJwhPNwl8TDLT/WV/697FMP+yXgbm
 kqYiVbje8PqfIoY5gPkNFKrnJe7Pbt8HEnaUAg0OkYt9sQ7pjZgVnTRhzTyAoYDNSTr8QRZA/8M
 0wa1NGcsLYE+3KjjSCUz6nkAQFQ1SOaluJc1W3joqLeyMdOYYfcUFYuOdMKPA1+kw6W7QSXqpN1
 7L3DNS4eo953nTQGj2P9OL1ddTQqyLzZdxDyEqcz1uP6PaM8IOFJ0sPCRodVZ1kEuw849jasydz
 y45227Epzch8TbJ340ta1J5q8WyV5MQlIC7a75DeM2NH1AFq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8Fi9aZNTMdtT
 nonPZXH3gX9uSJPegt6FiJHVzRmnY1eqA2mWYtUNkSlshY6q52C4mrYHOfQHdJMIc1jMbQCrOzg
 qp0S2B/BstTgpckDxL2ZJT7YUJqF74w=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c46 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: ol62mBAa1Mh6gyA5n8ICkkiedD6X-RPJ
X-Proofpoint-GUID: ol62mBAa1Mh6gyA5n8ICkkiedD6X-RPJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXzPapKkKtZez9
 /0W5AnICCbNjigs5RPV/hv+QqF+7Sexd7puT74E8+pPT0qvpkqj23W4Rl40Uxr5nITktCiYJDkq
 4+MjK+xAwG4i8MELny1A+cGk3axrz72IimAUQ6bkh5zNuTzqBNTVmFOlZOJF2cztdEXzVJO7U11
 UmOoYaOOKJ3eknzt5vWfwPQhjxYkU/bBgkA8Itplm3/wxVxsT4lqXfFZazlz5LN+eMW4cKTjJ9F
 ZqnBv5a7WfOpMAQrIAcWOcTXwbgsCwGF4GMR/W8Fuc9woC/wkzgc2z2Es9WMWWZtS5G8Sn9F6Ui
 /+tvtwpMPJeBowMVRKcB6A0lHbzjx36dOW1EDl5y/j8mMgXMlgBhuZwlJfdJBOlP6/XdJ1KxAym
 5GZ9ukbnYuEQL9khs+6xqfYaHR5+Mcr1tLBi+Pujkk2XEiJY+Nt469fH180q3mdnmPDALRhsc17
 PniCNwsr0wXlGbRY3Tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

