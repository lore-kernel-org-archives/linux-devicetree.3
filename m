Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678849;
	b=PzWg2+XHwK6N5hhhRje1Dh6o80iIc7/HyNDfami2WnQ6nQkVPUsJmSUAErDLEV4NbNiz
	 PrGGFwXdnrnB16fQGYNZwI+0vkZPKVqax6p3vgjBMYrph+7O1DNProAnu3gkDSlQWHJbc
	 Wcuxv5FGJRCeX2t0Ahzkw6TcLwKtQBFfUhBAjxmAzakaMM2kUJvj87y8clGcwxkx73vkS
	 MDp9J2SMFf+dqh3eneXs8lg0SZ5mImzqq+4296zIRiyUcEMURleP0ENneOPTA2/3/HUiv
	 koRpEyKE7ebkYxPKcN0jI7GW9iFBEPXoQVhyMf+vz8GQYpwnx7lCY0dnoKXL0TKCsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=BB6RjuC9e3cn+4TfS1zTVtE7acL51GWCAZ1u8WiFX4uoAOY7TcI4ixz0/FFioWldbCJr
	 OawKnRvAlJuO+cqHvMO/zzIOqP0akpWAIkvZrDThpl9sDKiW2VCWL40w3asokNEjzZEPA
	 1vJEc+Ay/2lWZYajYkl06pcwOuLuIIYwp/oR+TIrNbHBRyndrMOTu1JSTAUFhclEMIZfx
	 +Jm3XoWioajNSzdrtYNwOTifZW4x9iMZcwO/G0ekg9b4MQrwDYLKn2pD2cZS/ojkCOFdc
	 uHTzNN/x1+HRGfQzuJ/LRSVJ/mGpuAYwMDrIVxve9UloV4P3s3UDfcg+Nxcg4tgsGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0430E606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0430E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u48c954919
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=CcVW6zfaW+eergjW
	8WmZ7lUc9HKJ4eiMBfdJAkU6elxjmurED93eETUWQusssfA/XzMh6cl9X7bhXOw0
	FmspKG/u218tTrBALZeBSXu3Oa5RxE6Hf9fvEJ5ThDaONZ/6c0e8Cbmt+m7J45KU
	xXG4bRR/BQzYnqPn8DANCG7zi3UEWAePzCpRehnwVQ/yC/jRcX3h9IPAH30sJUKR
	bw+xAqxYAD4gTxDaUuryAZ1VGI69Eb5zJHZ4Qu+YDmo77nr0WArfT21VLb18mQYw
	2ncnmFWYJc35FonoiiDRkxwQWLikTfrWVZLvqZYaYwIVTcj14wNAjYWT8QmOcj1/
	6c/6QA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrw9r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so284489185a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678847; x=1798283647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=fBbr6TLEbK/NOQHWK6m1wht/PjvWGvJNZiRZlPfAQu+7FEJd4M+04P9jnsu77pyzjO
         EFY0QFsVtSPpVR+vVQmzH1Nh4CKcBoeb0H7Y/k5NukRhdlqhnAX4xDiHtrMreFBFZMf2
         dQZrFroUo3fneLxQk1DB6/cWr1fRaCgSRCiWdcVUR/T/PweLz/9MKjbWB0l1TkljnNOm
         y6oer9q1REZK2SkjkmaeOB5YLItCogiBTgHQJy+M/GqeNwzjliWP6144XZbk/353iLhj
         ORo/WzflJHSaIErzV/5tptR8oMOfx+trovn51Q9Jp+CcpfECa3v2TIytmg58w2UaYSuR
         I0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678847; x=1798283647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=IjxGIRDkjJaqz5HddoOaKCMmjt9af0MKRO4B+BgUd0VyWnB2ATZ/4wAxU1hx1kQrzx
         1Iu+oBZY0DQ801ZcKMmynonnF7/seMdkPPLeGIPXepurYCvtAqC5VLtbcYnrGCsljpUk
         XRePKlEXil/9bFFN8VbqTAvYk4R0fqfn+CYD8rQW/3smPbZKkBK9fuxCEAkDrET3RKqo
         E6MZQlg8vCJH5iusymczVhvO7QALm6r6hSP/xVQnIKWv+s+BCgy5XM7LbRbE3Y+FixEW
         KLvc4SZyCKj50BMmq2TF7nTZ5qEUWHo2l/86x6ZcbpGufbKuc6mCmbfR5MzPH19vU87E
         csZg==
X-Forwarded-Encrypted: i=1; AL+hErHqg0m1spSBRBJ1ea7OvJWYy8kqZw9Qxt3oNPAqyaUfAMH4eL5iSr5HsjBJi8F4LhqobpiW0cBg4THD@vger.kernel.org
X-Gm-Message-State: AB4q+uEi8Bll6wXYfO9XwZD6N4KHqfk48kusXhazaH88UX9xXH654Azd
	5Rlj5D9qlTTeLaxeDYEFmCttADtr5z0Eq/G9kygoaSnJbax/YME7ws47QUH1qexAvLw4OaCyGfW
	dlKHRmyvDtCSxIqndMRB8a06h6f+2Ac2oncIHvmot+U/MiRl4iPhMl8mqb8EnzMvX
X-Gm-Gg: AZFdTZdQ/RZN8Dcf7PED7WmBThFuzbLbv686lGWCl5iqdsRO/VIBCV1tCokNQzMW+9G
	5l1lW2Eo9CO3EyvYBjVuTn1aJClrPTDGunE01A9r4qhSnRew5Uw9eAoWtSg2Fw/TJM9IucBG1Wm
	Tjidpl+8m0iGzgz2vX5D/7wm39Bkh51oi1mBcpcjxaVQayJWU2laRYApDmuzNvpW272lyn5TcBC
	wgQ1UdR2gDu9zVFl3JR3BGQY6y4kOJFKFwIJ7wQYEjIrlhae8DEaKnt3Dbfcff+8JCsqMexrZh5
	NXqMWiDzalRSbup9YM76rs2LLwuSal5VbFcKkjiPx5+Y6Qtri4eQeEwAXVZeyXXQvQfbiwpb3lQ
	qfXqvLGrLogStCpWiY4ROg1c8iweGz1v7pmD+oTsRs5S/G3NISh9YUnc701h7tiba7kVb9sB19A
	z2B0D/Gcpg7ficK4bOKlNMc8/K5Uv08X7UanZ2SLfNVkV3NubbJoxcXUIidEy/mTa2vu17WeU/
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158257585a.79.1797678847295;
        Sat, 19 Dec 2026 03:14:07 -0800 (PST)
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158253585a.79.1797678846739;
        Sat, 19 Dec 2026 03:14:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:56 +0200
Subject: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
Message-Id: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb11xdY0seND+EHbXU0aUlHm3jaeMRI1+j45
 UKxeXcEPY2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9QAKCRCLPIo+Aiko
 1WjXB/92Sl11aDplqaCIE+bEw8NQ2vPMMQ3agoq8jq6pB9xcuP1KJdhmAeo40C9toCDcQqnbatq
 g31OFczBNS2Rf0xIE0m7aDvSKwANtc2oYTYSeZB5VP3wJ5kt6esW1dAlB2FYVCNrIAJk9vsW2cw
 8bAjND2dys6ovGfltlL8G6SrWUG+94dScW5mkCEe9zvmgqoyKcEMWKdlc6pidzZfE9BDtOfsbQL
 pRZwL3z+IPV6MvTdBOmttZJreKzNC4cQz4u7vMFkG0bfx8CgbZiCDV6mprZ7Xb/x7fsaByp6eyB
 iyeZalBdU/fxu7ysSSZXicQ6WA1S4A+UJSJ8Z7TN57cfjOQa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: W2oXfZjGGYiCQ2isXFcxNRICGc1oldEh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzo9bNP4HdKON
 SywpFZNXRo8fLDUV2iS5kC1DNJdQ4JpFLb9RmZ16khBzf4RqBWF63u9XlXNGCxMQ2tRsQcdZvSL
 euJyZ85bD1SRnPJLOQlSPah5YTcrj6A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5W2DlTpChhQF
 +6EQlwLO2LO/7Vdebz1pbCGpQUyX32Q0TiLQ1wdYGFu850Nj2i7mrhS0odA4Z/6y69v2PQLlzrj
 oqJ+6ALjFxizqN0J1Jb1EyGC1PYVtyyGIE/sok750USDxn/QTRgJgp59KyvgtyFEfe7UmBFJaY3
 Ene81jYVBCOMxZhG9oPoHlXCvkzDTGeJXWAIO8/ks06IOjaWjZlSeQEdtMDC8Kw3D7UVJArx8gd
 uSB5R/aoOKX3QagKtv6+Se5bu93utLqA4iAk5WWA8kK638PmsbehEvjCsuQ7oncP7Q5wM/E40pd
 Q+oxwTcxYgBN+R0gOoXc/s9WwoUxeZNzdX6d2ZZprkDGHCGyy21kGIB75ehtgMQBxn40B09of0L
 A9k0Y7pTcHJtCUdbuscujC1cTirsWQr7WO24NgHPsLRM+5uyxPMjF3Uw4NE0ajLW65gQgjH+GjI
 wTQ9PRuy03MLMmXU+OQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2666ff cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: W2oXfZjGGYiCQ2isXFcxNRICGc1oldEh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

