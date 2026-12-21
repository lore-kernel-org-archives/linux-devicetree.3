Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826914;
	b=H9StUrQnnT8yFL3cBiV/jrR1t8i5vn1qh+gfQW/gvoePkhK849QLTe2/WX8izwXupZrB
	 rmnNk2reZrusEsMTLJJhdq/f7HYcyF+uRZO60Ir72qMVdySWSUaI2akfRboPHACS9hGbP
	 aYmuiGrmkbSgoifnAQYmYwgp3Ta0TuV74DlhhLXrisr6IxYWnkclKaW+94nTjS/2cLwyc
	 +yTpw9wHli6vHGv5UmdHJXrI+UscnYSV5UWLLTLQjp7AhUDvws+g7xOU9YDG1X7rfhg5G
	 Vpuvic9jjqDGTm51xJYwqDrxqTigUPuIncDRqr28M6D98KuKL07i3R/LeBfmXf6WlFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
	b=hCB6Qv7KpRdH0GcOSdyoZsZVXbY0vtEqGwXZ1/Dix3RfoF0RqS6xWItj7kwOg1bz7vqM
	 rII004C4xBGWL6aejUfNYiRgApamiWe3EfJ7b8dmRmbK/hlWP3AmOQ8CZucJ7m38iNm8w
	 vuQkf8nNBMhqvqxC3C+hAOijJi3AEhToVnZRVzZ8xq9JwN2m/CYpwi0C7iPRI2ATXr1Wx
	 1C0FFGlRakSvn0qsmablCYZvXpYx4VTF47LSWuTngMhM0HbdvAQ0jMZ6w4ys9SPN5KQl2
	 WlSSTekUZTFQvahT5OyjRlwsN2AuyK+g6RXNhePYh/z3Yv1F7/ZshfP6VJKW5eJr2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLZpaRyZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwQ0ZxkP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1854B606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1854B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLZpaRyZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwQ0ZxkP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vCPd2655444
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SYepDQ3KlM9
	0v2o77BHakUqcyvPzmBnXpM0qWZasThg=; b=bLZpaRyZhSiAebNwxDGWn+hbPeX
	LkOu+Cg92hiANvQx0Be/RWVrJQNrQjaSgdqFOR89pijryPsGXzqPB+CuKRKUFzNS
	n9xpqe5i3xreFiRkqKVIfnH/pKMZbMaUkpwMsJrt0xPLxy9wG4nzWyU6JlrznOEt
	XMOA6m70aerJlKk7/9zmGOfew8MjxTQ25rT7V4UbSb2svBcG29wVw5lToHQxtXlA
	VSRgEHryj22XZrMHKpVPNLQgsNYeeaEzMOS76D0vIacQhWcb8cOv6wMT8Wo0mhFu
	Tj+oR0UfMJmfAKUM69DbGduaKtSiQ5yhsZn8tCtUAz1FBKDab+yGo/XYFMQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymnhf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso5447599eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826912; x=1798431712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=bwQ0ZxkPZk2m79Hjqsgc2iASA1kk9ei2Y1ovLeWTEEpE8Lo6kQqDT6/4sJSElqe/1O
         z8P4JxBLLVOl3IOh6Z69CMh1PjYYf+UwopWDbCacOWiumO4HUyMJ8ziIwN+PEqXsNUcL
         JH4Bkrt1q1uLjVSOvJyL0m8cb6jXez75cYwwRMgySHre/n3YBs0v5c5qshOOd4dEW6T1
         Fsp1NfKni+hqHKLv+tY2VjexJtkEh10GwrB/EIJZF41O/ChB6rbqER+yWj4qjxXSAV6r
         SXPVFyqYjNcOZIEwNBHreu4rqHtsEsMBIFqUeEo/bLQtis7Hl2zLhUL7iXsz/v7uG277
         yDiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826912; x=1798431712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=04EabhQkFSsjqmcadydttuyX3bQhnZrs5azqeIrtL6gfIjYNM1cCxRJKk+NK2YaaIB
         +XSmhyfOvhXh3cuhfxNyh6/MKN4qILsw8EcobNlQn8Ykz8vbjaRSHpTwOFMwDP6Zs4Qc
         1rVzr2n2z91wog6MGSg1a9Wqtio/xfdvJks2XMKPPvFKICxLLMzLr9mkSffnpEir81D6
         XLxYblq14bNFe08k/rr4kAp7snPl6EF2KpfZXArREGkG4a2RIb1rSFxr/gWgLlfWiJhb
         Dn7zxn5MpoZvTx/DtXmr0V8YaH+QcZUsSgmKGilSiw6V0YITfU8k0yyxv9goXijLksXt
         sp2w==
X-Forwarded-Encrypted: i=1; AL+hErHWlmjp/TTkbyS3LLo61cZ34jTsW2r9fg1jfnppRxAN670KEJ//lkKZgazB0z24/9tKvddSwQyUJvMj@vger.kernel.org
X-Gm-Message-State: AB4q+uEKsh6G5u4WZ3c80VFNeyVZgcJFGlhFqsdFbuf0WGCfGyZnhMpJ
	+ozdaThxH3jdZVwkOFRNdjcaMmlBvnLvxai91b6ic8wA8vGbbImV2ojXLKvThczcqJAVL5aN1mq
	oZr5p8AcKYQ0NMQw+UUbtrJ/ZqlMx6esaJGcLOvtnmXFvlH2MzRgueD6kyaAxWrBZ
X-Gm-Gg: AZFdTZfbpeFqpKHjcv++dpbkVgt/fFR5XREVBR6n04lHnRZdkug2ZzSoyDTfH1to2r3
	4OgHnpKTIKIrlOibnFfExqKwik0cVnqIw/VHaLnw3q7WkZmnwm47H21E0SLTwyd+wp4CD6Wks1x
	z8JbDDSlEdCQ3QNxA2r1kHEUvsHg90LTszmVokA9AXttLrFBwn3FOk22fIhBjGmPpQIaa0LO1nG
	HMUL5BKBAyXOsB/ZuVfAEny/taAT4lO++LjgWp1WQ6k8qe0ULZIpf2N2D8ILtLUDl7/CVZ/RGFr
	X+PRAWSnSgcN7GGqLykqbFK5RbAQflPSMKPQ8AAsIvGNEqpWCH+ivIg9Z6dx8qyEDSpFDIrsC1f
	p3lX63CMtCUUAZzadCGD+P/H6cnV07HpogGurZu9G43EXBkyGpTlbwv4XVBaCjveTlxPkxT3tJA
	Qfd2QiMGwFlM+XwldHmVNaRuDcYf7/nkQXkqNMa6UrsQY=
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr8200835eec.16.1797826911890;
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr8200797eec.16.1797826911332;
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:22 +0800
Message-ID: <20261221042122.589741-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX6Zjb4Ht7nZJ/
 eGtao4sbYki0w1GWTMSZ/K1S4tAxahxlEtdX62QOveqwDR+2cfwgGw1lvwj1LQg7hwOv3XfBYEB
 i82fNH1+vACUaJxYRzWhVrSibRGV9Kk=
X-Proofpoint-GUID: _vz2RpHH1x-qw8IV6C7Hq9CY6saWjO2f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX7UgtOeqt0YLY
 QhEkAKim5thW0rc/Hq6blvgK048nsyxqBBvZtMgdf2szn8UpLgltk79I7glyIt7lk1EnoEdUF3y
 EGC3ixAuoOmyJsvrznKZNRdP/KzUd8mUXMZnmUbaxDzCArTpWiCEQAp9HrSy9j/nKvhDVADodeU
 S+AhWiQ3x1yQFxTV9q8zu5qaCW7qzqQqSOl9Vh22hJhS+geAzSEDb27QYbcPiD6t6v0CzPaPUcn
 JlOz3tsWrFjTGp+YzKyyyOIIvlKXgF+8VMTW+LjELXoKXpenof/Iv5+YfNWLr2jDQ4TOe2xBO56
 pFGvQyzTwhoVeiJS5T/Z9fodupZLzzBS/MwrAdLlAl3O8oRx39Cl73w8KdIBnRigxqLl57hdslv
 oPVJOu41I/pfRsv0E6YsUtFl1jVb6SVqj42aKOviaW/pFEKuCQ/3zLAtrw7ewxjwY2hUYV8icXb
 5hTAWpi0CNDE85mjwOg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28a960 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=f1cM6hnKwqX_T7CTJdoA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: _vz2RpHH1x-qw8IV6C7Hq9CY6saWjO2f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210012

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..602d0197fa3b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -803,6 +803,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

