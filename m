Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016364;
	b=Ho7s5OZG+sc0TZF1BfAh5oBANG7Qxz6lLV+fNHK4iARU1clb2xTVgVSRtcHj2ALjvSWZ
	 eJcZ/AzvLceYDmhTjje+j3YkhnyHZ/cECj4Su6DpLUKeaBlSNTYU6ZQu4KyQ5kUYvGn9o
	 YNl4zhOJBCDhPVsdxJkGyPLR7rFAvFzeZahX767qUQdhGdqhfzek30kIj94bHi66nBEfh
	 PeRjpfgz2UY437dIpE7d6mLy0hRoHFKRICYLjyhmzpdKpS/hU4DYIQU8gq2/XTzPKAaMf
	 zlN0V2l3i1tTWFP0Yd1MgZ3hC0Kn3f2LDJtkodwsCsgvrGsUNyv13VyzocqmtcZycZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
	b=yceL5vUIfd53hTYhmcpqjxcdOtR2CzA1APWRLU6J2GmmgQptdUoYCyljkj7AKC7XdN7N
	 NKiyCh3hcxdlr44NmGQiydgfcqcYjIcrN9e436R3yWapDJkaPtkDHXlM2ormmwSoJvKWV
	 p1SQbTNASkH1jUAOyR3ADThVjFLvxQrh21pV/hGbxJtrEihFe1kV+d7LUR3I6iZpjh+9o
	 3GEaiyzDaHM4k54MkqlMB5+mTRYP6eJX7dV4lHIPsE1I4Rr+wzdtAYUCktPG8zrewVoLu
	 rbRAjjC6U80WoXgkM0WzY+/+wr0JIgUSQdiTdELfGUqj9v7v17S2SxWAs+SoXTY4ZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CAD606A33E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CAD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pH2v1864206
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=; b=e3HcZxkT5BIapDBe
	aQaFOyjvVAYIrKBBwoJKSgQqUAEKJXqnOJnXSIGaergq5/el22lu/xw/KoK6/kYT
	55CDf4v++9dooHveEzWGGTX9D/pVuf/jZIUvnT4EtccvitokA7r2Zb65DpxbHlfa
	b4PZhBvTzvqF/iDe9DmP6gd4t8EsL4zxE0HFdqNflewNOYzrJ4VyEG8sgvYSnzs4
	cooIVEH3QJe9nn907E4cwu/jc81arsxjCj73PDPavDYFre+vR/OHFgEBeVMGZBaW
	njMYHYADlJuUd27ZWGS1rA8FfxXQQfQCDk6ASCWvDjSOnR4nWoU84WihKJLKREwd
	lnFl2Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bga85w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso24886805ad.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016361; x=1798621161; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=Nmko09+2OOHNcTZdQydTPZraG2VQnrShfqdd/VHOcT34CJJ1C7Weo41Jh5Q9UI4/mH
         2TKRs/t3YQTNfZ96flvUf7zBAWw0Crskv+AQX8bGH4InrRUlGDDf1c2hFm9Bj0RQCqiJ
         JHtCOAwfTwC8k2KQCcXHQoVzaBETAmfDRK1l9Fi5m0kf5DWmW0/hNLSN+e94YctEJEby
         uZgiw5l7L8lKdHvnsxmmMCTMAp+EuFu04GL0psgYCYIPmQAmnJNVPkS41EgWAG2iRj7m
         7MjtsO5ZzMlLNvqPWCkrx0Q/tpEdDbza92VeS4fXgMWGPjgv/QjWawseA0p8e3yQATnR
         BmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016361; x=1798621161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=RnYRD7txvjCfIRVgwZQRX2H3sLZ3eSYLPtk2SGg64LWNB2DAkv347OfCgLDO9+ZFNG
         ojcPcL9ZT+May267cd6891BXZefJkpkn9WFe03lSwAhUnzPIEugGA+uCmkKvQh/PewPz
         QMrPpU7waEnMwHvkfDQlyxkd97f5lzrnMQzGfDYlryOD+Nl5KAi1iO59Jf1qKPXe+vFc
         +k4FNmvKW3DRI4bcdjkcgVcXk5cQOrAfw+6cDmBIaFdw0mAZpk3TVpkva01zl3ysOBhA
         tYqRE2uC6iS8JtVBqCBV1XfLtXJE95vL7BJWVSunLjfrJShYKJb468i09hL4eoYW94/9
         l7XA==
X-Forwarded-Encrypted: i=1; AL+hErEvop2pQqE7YbCDhm1IQsfc2KOwZFraWf2MMNPFSbF/7ZRi0SkzpQatSMnZSvsA89nvO/uE9c4boicQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHD0+CG4msTicMYFs2yG8+wZWY1CI5jNu+kFCJ0FeC9DCf26xCD
	FqeM3x4PXI3XdDki4VvYQN1HsGOVqKcyqXYnxTVyV81ChuOeKSDncLyBmB0BdNoaAcdpL8/ti8c
	1HYBhc+eG/SxjI2P86bFRJV2ETyRP3/cCpqvtSmka/qhpLGxlp5qdaUdhE5/xWCRW
X-Gm-Gg: AZFdTZcNsxFS2xOSp8nC2vFlkiGXt3hQPV3sIjwgrQfMqIzrf9VdrWPT2n2hSjSwB7P
	tz42tpHdF4WLqbYS0uOla3bBllKoXw4vaoFfBUgUsAuTpLm8I3G+d2cVVceij4ZBUaWayFGfoPU
	H9+3aYbPb6eAmUdrLin3PFrCj5zs0Lh0YNP7YXglcxvdMk8pUYImb6kdH6IwaVybO2KAordP1v+
	k79nANqEo/OctfngiirL/JfEVtW2182jKdLRsaDLngbgqBN8xvjO9JxpmF7CwHm8Rvq7NPxFPZe
	IaM5Zg+wfL28oVzGzV06uzu8imPjyHwxXA01nqoKyeSkAnumiT5KP81avEatKe6x83PbhkBPyRY
	GJR6zlLEGvDzBKomzjlCBiqXs/KEmO3cXyas/77knzwJFPon69M1q0XGgbNZmWYC3bytDy/xqF0
	PWDYDRUXAKrpKAFPm9jkmrOSrrfQ81Yh2CasSUsGh14ZqoDbUGKA==
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434595ad.2.1798016361204;
        Wed, 23 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434445ad.2.1798016360782;
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:10 +0800
Subject: [PATCH 9/9] arm64: dts: qcom: glymur: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-9-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1219;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=hpF9uC40Ei6Yuvoba8YOP8ij05uCRfoeWfmXiFpgGkU=;
 b=abWWM1QA3bPV1sdt31ia8O3PPJoZCrmwqPcChw1eZV/aCiA7CgazYzs+DmkHm1CW1gexutIdC
 qdgByUc7IDOCNow7fI5p06p69iYI8E8OG7LeHvI6FdA1nnA26dXuR21
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: i40N6GwzGA8Snz-k6jtaB63n8tDiCBN3
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b8d6a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hXPkmdopfgIuQXmDa1EA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: i40N6GwzGA8Snz-k6jtaB63n8tDiCBN3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX2XH7U+EAgPOW
 lOn8pSagsWDs729ZlaS5tLs95TPPjrqmzsWfTgC1HqzgmbvwF+IEI6kSxQG1nzVHu9a3pSKunfx
 rWGYQyJ8d2VF0H93vWxmkl6jMW1cdLY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX6mD98B2MDBCy
 vr+taJ+70IveIoU9+eM+xF2JHZGA452Kt2zuFC06tDRGWQ3dk7X1hlCgJfoaXYE8pjEGYzZ2r7g
 mKU7bTCfXdRs4MNfJp5qojTHokweklfc5cUqh2iLcpW9GLCKBKpW996hTgoAY2CCOiT9As3ua0a
 QmfZg7kN44ETEW2xe6kNsTTU9CDENF6iw/ityGFavJo7vJMeH9IlAZFGR2HLBJnGdCEMWSjNfLc
 OUp1Zy/LBPBvsoSBDbWfKWfXw7a5pU1lYr1Guug/EKVDX+eokAzw3F0Gq/4IvL2JN+nuL7mvuAa
 1cOFOEBGIF6jCjn5oDGB8ynj6SwuUkIuB5YgsIwCmjLwUPxNDH1nm2btHQzV8L14kWBgSyBEKPp
 FcFnKjzrvd7evBbzrhATEtK5vjbhWrDW5Xxc67bPWgTxpK8L3IogH7ETPn1S2LnpQZ8zNBSSudZ
 IKj7nM2jH84OLk47KTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Glymur firmware parses 56-byte dump table entries, hence the
qcom,dump-table-56 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..d9efec42fa80 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8233,6 +8233,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,glymur-dump-table",
+					     "qcom,dump-table-56";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

