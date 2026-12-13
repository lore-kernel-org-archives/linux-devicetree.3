Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148550;
	b=R/M3B/cvCmVRrMzUbE9Fqg2tGs6INTOCDOukqIhhvOeNDL1T9+9BemDoo6SDZySzjMbO
	 NUvUdubjB26Rp4bnCsuHhVtQh9KVErwSLar4TZUtmyA0MyFYzPFo+BouZQMZHI25sICJj
	 RPtB60vlfmEZLIzVSlWbrW0w7bMNl4sO5a90eh8vpRWa7OCrPUM74qu/rgu09efsgvT9G
	 Xht6d4gSUKm3NlL9EdQIJPgM+gzr9Ni095nnBHxfy+Yi8LcwOU4BbkYQia21E/nKUUNud
	 V9/Sr9wyyxw2GjElmNZRmn6VgTTvkN36pP78DOSAmknGGX6otV1skyDzj/qa6z8iZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
	b=auJlS2xXqj4fovXhknAWTjgSHp/1+SKlblVW+eMZrXS8NaQNNIVbtblGkrSym0WTCL94
	 EVeep11klsoNL7LYpJRR9vYbjIwO2vVV0/D101Q1ay4DFjdMcPubCUdlMBuumZ4EZ3ySX
	 xOMA9fwzuYQKLsgWqXFgFDXvnOR6HiEM/FWhuU16V9wfpTa9OtBJG/tvJvGtVI/prnKGt
	 +W0PFzOdKe0rbl5OcF2y7r5/DzLAXk5/hKLQ0/jmv4PfthvixTzK+AYcoKMXvIkyl2fM7
	 Kwp/lSEHb4U8wEVaOJWWZ0Xh6Wot62/BsH8v9j85WwhC+EwHkBEcIjZJRPdZnWTuogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRzk9Ie7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICCxe2Vo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57595606A336
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57595606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRzk9Ie7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICCxe2Vo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIabAU443601
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=u88VsDkhcPG
	DBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=; b=VRzk9Ie7jtQlB501Ec9/9qTQrNx
	r5x5KYujhvkkgK14nG4LG4YRQab2ABet+VRLx8Fi93nu1m4xo9XyYFkXcv3U1aq6
	/+qROBpHtaNOHdWGxhh5wvNXHi6VmbiiY954DQZTlSLzrf7uYQdA707Pe3mNCKUw
	6TfG9faTDsUSHAlJ5AqSTIYhvKBvDeOWwBb5l2pp+RKiKjYfnHo3zYztHGkGTl3s
	QE7+G7kIHwWNV58wO+CuxWYJuf02NDTCE/DTYnHILbawQiAUFAaMhPF7QU+7BU5c
	GPs/b7DxzkUDq0rNytT6eRIsCNPrIdqITmqe4GfsdsmGxCshrAP2wxmcLEg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt28ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so7285941eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148548; x=1797753348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
        b=ICCxe2VoqKRT3so84elaV/hqDKlkVH4Em1Bm6p3hQ66tq0+H3wbnStJzmf66n6qstK
         YlzcE/NaiLFpZBvwEnfZLMS1GF9KtxLS4ABNs+wUQFCi9J7sfE4D7oO/rFrshHH2kRC1
         nnAU4FcpqXUwHjPHji7ZA0eN8kqygSzxk5q2ya6AUsnbWrBTCCvzxG4tN2/RIs4sGld9
         /XL8dFvUfk59cO1XOZkXzJKZEoFLfOCuEehZwXV+5b3NXnt50wm58+KlUmnIWOecOqGC
         Rg8pShTZkei/zWzwyx8J3FRvWalGSctk4jk3l1rc1BAXMpN2zLI3LmuGOPdfnqbZlL9/
         Ioqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148548; x=1797753348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
        b=AmT8OA4GHfgXB2gTnsJoQTRB9ZFPtSKO/qwnS3r0iyk9r+l38VbE1iv8EHKKjz2U6A
         iQsG0ISswqTNIsQ1u5VVmWxNabbQfTQfniWQy7MAM2CKsDxnqw+XAuvYLrmC8o4x9A8C
         UFnmYFaHI+o7VUsQRM8kFzQ1EeP62vnDy10Mg3b7MRcmKEMngZKIiFmRcXzQRo1paHTp
         /hqu2Lr6aIK+nLq4ezQUIBN/ekwRo6y338GbkG5X0ikshB0kWY7t31XOsLUFuQKgo1pM
         REINL4lTvCKFkC0IOLx6TQONTTpaeLOFkK/QJg3CwjDZ9kno1G7XZpxklhyHecZUG8Y1
         j5sg==
X-Forwarded-Encrypted: i=1; AL+hErFx4CxxmESy19m3gqCJqlrEd/TVt75H26lBBI9qTNTIbJYEWhu0r/SRG5gvIvDeFb0raCTOM8cte2Wt@vger.kernel.org
X-Gm-Message-State: AB4q+uEcZSp87BJV2tGJXRvw7kewMGzmCHtPhwaV0m0tK6AM66CJz9vr
	sXxMx3s6C1g5YYN/t5xY3zp2bIeR/g23eeAWCMOXMgRpnUIc9jKBdWWqBUP1+FDT067tZnwxh+s
	SBDB+oN6rJxtFUxKG4mIGKFTfUVa5ulkUfR0avnEb0pJAcfFAaabEyCIgrVKG+Haj
X-Gm-Gg: AZFdTZezQQj0lEMTbPtoFqQQVI2wgBhuuZJRCcttLziQy8m804qVd8ihyhV/J6EFwZp
	fqNFJT1AIkn0WtaRc0EKOnCkGTV4/VeGLXhnPY78fwr8VgpnJZGLmhLOP5ow6YO9H+MsjpqPL9i
	YPLZVtHOWQBa9am9U4Rd+3oe4/0uia2ph25LEXhDd+k/ddum39X8F/so/z1KCYNwPq6DInuTdzW
	sOCf+Nf0iEhmUoc5Ncyqh3hyLNQeE4/rjQW+hA18TbmswrTNYx/JhEZi57YegGbLld6TSLhVQ+y
	916faBxSZxR30FIR/h8BZUmjrPM9YL4MKHJVdl2oh0Pyhf1vXPMldd90RTUWKylNN4wDDh/yxnu
	qUvrj6HXx1iqfQx0Ybc79Hexny0tIwFnV450QG57JwKzTXsWmsJP5wAiwcgad2RXVnmKaN/VMRn
	jNbFGSa6O504zYy5mS7kUvw0AsGDTnay1ZW8jJoL6OkPg=
X-Received: by 2002:a05:7300:a888:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389fc804e85mr3628238eec.1.1797148547999;
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
X-Received: by 2002:a05:7300:a888:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389fc804e85mr3628208eec.1.1797148547469;
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:39 +0800
Message-ID: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1e4f84 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=PPyS6z6WqdWIhFtcdWsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8YFqM2BAam/k
 1EDbdAlMuE4BNIeAlc7a9wIHnth+TaaoE+xIikLEL4PIehHtkhxCzQngEwzBOtBZN6viDuC1TWv
 3edYl8E2nmKiuo/TpiDiUfmri7ufdEKV8iDp2ZDdaJiLvyawiY45UzK7dVT4Gthjdfm/7vGJ8x3
 lk8CPyzv6gFaHEC3HA3oMH6bMu6/bP27l60TODgCFMbBfecmyWtcXaGYSqbKmMlU185V16ZfNOC
 A3BY1nm+bB4N5G6PixmXrPvCpr6GS3VeQgPMoV58dtgYeatXqC9bQvYSgeFd9A/CCU8XcAUtvB6
 WNg8v/rkLsCP8Fim9p8sULhKLUD4IFQ8RJpiLmlkOdgz4se5Zt6MQ3E5bTJyDqxpBpRmiYTzBfO
 m7kLimHV/ZcxCjr/YyhHURFNl7isZBcZxthfVlTdzQ2TzJYvNTU0YArUwFECV8agh7d1aYgGsWH
 91HozZT1xY/xJrY5N8w==
X-Proofpoint-GUID: NsZFt1tgQk7UquWaBY2_-yml5GADoHHx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/CbqknMOtvOq
 kQkf+GEn/aAw0xAEoX7UfX2//7AJQ/MVPeeAPVcqiA/FSd+A/O0ZK8aKYB7/DKaf+4XZx4YKTIX
 DBNgO2kqW1ImDbXq3DncD1W8Pfc9l+o=
X-Proofpoint-ORIG-GUID: NsZFt1tgQk7UquWaBY2_-yml5GADoHHx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda0..41c892988ce7 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -7859,9 +7859,9 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c0c 0x20>,
@@ -7869,9 +7869,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x20>,
@@ -7879,9 +7879,9 @@ compute-cb@13 {
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 
 						iommus = <&apps_smmu 0x196e 0x0>,
 							 <&apps_smmu 0x0c0e 0x20>,
-- 
2.43.0

