Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502157;
	b=o51RbzO/wSX6qWcqZesec8dRsPrYYFCUE+HjW1SlVN2RMm81k8p2NsOnmgKCkK9ztVPY
	 Kk/qV0Cb2EN+vvxJsK7XyzZrBqRBeRFcbXV+OOnzgDvP3kmd5W1+/36/tBctb+AczWtYt
	 NYa1/cpj9FSxXN+TTidyV3+BVyX0ct+R3OSu9caXkoFS11SprZ22pJPeFh6quaxCxTGKO
	 vSsbmgrwSIQGg8wKG6ZgcMf5uj6ASQYKG4BoooPIy6C+osUpx7103CUhvaWAHEWZ6AKhO
	 TRjEDf+0HFNR7iLRo+aV/aik+IGSnbvtja/Vo2SWGR78wfyE0ocMtxacxcGmMCgD3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
	b=Xi7s3Bgz1lvmqGggrxaNdAvyc+vqLteEl0Lh0hy8HcQsVA92BB6mI5j2xJwXU+CYydFS
	 E+Iv9aBVSTSU7wOKKlCbfQLbIKhw3cOylXIqs/2Yly8eeCxRONWblTlAMdUKjr7zTq61w
	 i9gSJ3EjjpIyluYjjkuDyx9tMUlEVI3A7tGIa8JP1aHtrmmdd/FRSzZGsvQWd7QX8GINq
	 PmNdXKFf8WPYhpBdB2fVyOFnv9W279Zbr+Wkb3JGjoaZcSgNqF6hm4TDf63lqSRuGBnqi
	 ZX8DgWgBLClFxZrGWjgU4VXaVwf6mZVnRRSR+RCs8nX2HYN+oUM6wPebRy2wU04TFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C07606A69A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C07606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AOcR1013576
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=; b=TaTZJPKHYViFAcWA
	fx8V0bfvriwcr2bNk2KD3HzyfCQLPy1en0bswD+2nMBQoKeoocFGjC0p6DcIkA7l
	+f0//qxQqNl6v2ZP+xGD0U0IULL+YYA0T1TIEl2gXy+VUvz7myYwmlmF3rm7dNhg
	Wf4Sqny48l2iLI4h3PDSer//YI1By9U5MQeNvqLBN3QQR8aO65ZOmXYeH6CuOEFA
	0RGWIwfJ2LxEQc4d6N479OrPo4OFjh4S9PCtDEZ3TQlJLLoDay4/V9OZV336IDwH
	caWZoab/prUsVrHoSF1EWC7VZv1CrmBEWOAHT14T4ck4Gs8KNvASDV3VBfe6D8Bb
	1DhtUA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7ku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so123583585a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502155; x=1798106955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=VvuOEM83wd1vMxj2Eyv99S7nNaDA257Eb8yZhwhGhXQwIB33dxqJEjGXs+xTtci0Ct
         /RzxXtZONAn6/7pPFULzx64JLTBu+He26YiieFwAzT19q5fsqxcPQ43eccmYh+bcTovt
         hD8d5PcDg3BcX8W7aii8keIkTDYC7UsTeT2l4AVAwYn9OnWxrLP1+ZY/z6b5gIzlpVF8
         tI8gdW9RTqpe0JXKBxAAdclnsA4jSDKd32k28ACAxK+WRA9So5C1Xx1PZFObKdW9bmaW
         TpVh3kXbbb/LekkdaS2hBxXsemwnMYEHJ8fg/a/XZUYOohZcjl34O0Twp9j4m/QJ9NW9
         d3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502155; x=1798106955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=OVpG6aw1Yz8n/rWvbyM8EpucIXYKO2ObpDrDf4rA9HhbCUVMYK4AvQbC0YfThalVOs
         HS/E8c0m29LY8a8s4G7VXF8xpXAnYy+o7D6c6VZSbIikT18to8EZ2TAT2wY+ch94J4VQ
         UAk34spELyw+gBOmyLLXBnhwr2lXWA8RmdXfH4tY5fxAHRoU6BjMAE9riLW56hOrFHt/
         22ZuBUkPd6nSCMYZL573/TTmUTZcKsByPNwZtGJTwe8PwjIiRP4CNcwKTEG2sSwAqmeW
         0MaEs7OuYiRKwzyujnemLQ1xtYMtX6UTwUGslFpFdCs9YkZi9Ju5qYEeEs4o9OzDgenC
         gyjA==
X-Forwarded-Encrypted: i=1; AL+hErELYqvlozI72S7CAS5iQA8AG2d783PSRBEjEowCJ0eug+87LTohKYfKWQ4Q4ldensGHnOZvefm1Bj0Y@vger.kernel.org
X-Gm-Message-State: AB4q+uE/B39RCmlKzumiWbwzEkbqM6cYuU2iZtCM0HBMZL3EBTkAuoro
	tEjYGl+zYH60RzmSdKYF0ZymineWoufA18ClvmHSLlR4eItrjQQ33ld/Nsruzr3QXB4KXVexGRx
	gIGIinsgUclPwMEk7/3RYSEoss2ErrQID5ImIu/9gq9J2jL3Msr1ANxvuJXZJfuni
X-Gm-Gg: AZFdTZcJnhi8f03Ia6lkMQq5te8C+gfN85ZNpM3kMxPXoau6NKBoV1tYVdwxnpjLl1r
	hOSnqU8tY8HlQKDi6rMyVbWYH10JgG2DsN3G9sMqqiC3f7Ve8sMehI7+4zCxB9AEi5AzZws22GW
	bSaQsOeEu93tyfsYmrUQLRlKzRaKC3Wy4ek0KR5yJexLkB44NOsMjUrBEkEpCXM5pJulkYANv/Q
	vsoz0Pn9JN63hHnupqCwrShhK/YgM2VP3mlYN8rZbF56V/CxageVNkZzmHPyCwHDi6PAuwtFUAR
	FSdBQtS963IsUK2PkLF6Yl/DiIpIfOQOpa3HHIhnOYp8IAQ1rStTORVgOrbrbSai3Mrhqc+ilz0
	u8XuvcvCHUtaMQfI5OvtB+qzb0KD1zUdlhP4VUuY955k0XPcSvgRlxRx9z/QQ6F204JPmoTiD74
	fzZMru4WHG4WSwm8IKYesrYosTGyS/74q1jmhm8jzsmD4Ko4zPZn1U8aMzWrr48vERLdHbb6f2
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137938485a.51.1797502155344;
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137933985a.51.1797502154785;
        Thu, 17 Dec 2026 02:09:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:58 +0200
Subject: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit restarts
 to ten per second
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
Message-Id: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QR0FVzKQMV0dTQMrfHh7slnqUNg1yE9mZKY3y2Y24fI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TB0iXo8dU4RzHq0z4yryOPTEJoZANAFM9lr
 ai910wEbl6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1WDHB/9lEJ8qlYKbQzUtORc1aWSyDaFa9+aJpSXHdiK3sEsFdYZospfn8Bbz8+m4J8SmNPzNBYz
 3XkJLekm0njEdoak9rpNXbSco94DN9vXNTvQTBOtJY5LDeFx8ZRqTiOPyi2yCYFA+nzYKqhGGFn
 6ga9TxDYlEn2TRsMyg/TYIQcr9tAWyo8ljvphUa0OzJ3Dxizn/2mmoVIwKTxUbytaSBRQ5YQLbL
 bJR+4a1JdVtCX0XKi2Cn5UcDxUkT4r17EaslpwAnx5a3fGJJGs2t3KxchR0/ASU/e8OzjGrEBNn
 ukG6dsZhk7Q6D9BROln/MmDS6enJJs/R3G5lFWIL0PyEbH51
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX4eZZQNe6XAHr
 XbDnb8jPFBfHXW0DlMVEGInb3LzN1lNQFlMLOD6BzY7xRVYHeMPoNyiEcx0gjBLJGYk2GhfriV7
 oTgn0Lqhq4s51E6gdyW3sSwzr5GaKx8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX4ObuwBVIyIOT
 Am3gYTuqOlkZ+Ug9nCM7yCUFc0gmUNAXYJ+zdlX9EQidfXVJWqCcyAjIQQzQIM13YUohvg1y3VD
 89HIn/zEW731xHKkeEV69KjebHdGRq92CPf9pguF66pYzdkE0lrWciRpMY6mNbqEHUzsmQ4Eprx
 7mH22OyHtrzRwTnHdqJ5oQH2hCQ8beMTq583ZJcWUziR03gKV5Pw5sk8VAvJL2fppwVcVUB9YCm
 wfBIsrecYsvuZC6izm7QrJQyyky2j4TwlwilTow1HCINa5Qo6YBK/U3vgVCfl7T/Y1XnuAnCQ1w
 JPEGCQJdriMJoMSVxGbp/i4cwbkz6EEORfRYAm1QZq9gk4scUD1+QD8Mat684ERmOvu+zGVlMFo
 1DUq3PjPjPsKcwhQ+RJ7SXh0//eUGzSQAx0SSPphsIDAR/oTxAUjMjHTXWVLJtCx0LkMeuNIQd+
 uFyjcGlvRq2ExI3cSGA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4cc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=SDY1R_MP-aHvWO7LYdAA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: ZLJxJN8kavl2WE_zRn7KyZw2NCjQKD01
X-Proofpoint-ORIG-GUID: ZLJxJN8kavl2WE_zRn7KyZw2NCjQKD01
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-lcdb-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f7731f4e7ba5 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

-- 
2.47.3

