Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361213;
	b=vkjFiXSe6HkiC8zSztQRSL5f+ln1TSbN1WHMLJtE9B65rG65qEy7NcmlVecyvkbqJYNy
	 m2vSY/XwlDQe+7lwXOHyIXP2cE5Au4x5dpi6njkEJ3wujHx38aXtcaR2mE5lGXlhWP+zS
	 jisJkOzotJLr+/MGoaj4bOgwVZKXj4S15ZFL1AmuoWc0RRdR0JJ0Mx+c6yU6KSO3+Xgy5
	 +8CdCoGugDL8Lb5xG+7tYxW3oddmsXEBPeRpmSUno004bEAO5oY5rQMmGTJ+Vf4/87JlC
	 IwqzjzCZ+MycEtUPnPTFzCjrxZXomum3rzrB5+3TbsrJnSwMvMG4H7t7ZiTV62RHdEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
	b=Hdo9X0HK8FoIRERFs4RYkwEjTCmVGeDDJ3VwlckmWfxuPEFvT4dtmfeISqb33sEejKRW
	 PTIyOLwmN69j2oJZv2Y7mrnl5AKw1pedHmwsNjCUuhT/9LjOraU1a6yhD6IAru5e9X+xz
	 NnfbYivZV9CMak+HCquB4RI3bZOLJbi5ppDgt+IHvion1Y666nHjaYp3nnXr+SMC0C1D+
	 sjW7Ypbxx3/5qsb/T7F34wGW8+QFDJ6cGOVu42pjFqI8cWxlV7J3+FsCZJpNujB5XAI55
	 1Achu3ahV5vWgK8TneF3y+jgFCnEhaZXXYdBTgIJYlDccaiH5QzFxJK7wVqh398Pqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E530E606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E530E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7v2GS1320578
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=; b=enmRjpOnplOrCu2P
	bs7PeR842qocWo3fGyKWn+GF0qmC40SwPfS8Uw9nuAbhxF9cB1inaEsk7ADjo5nc
	gleXcE/o7UE7P0r8JNt/QZNDJFVm8SY1stElcIOmIPqxKGGN6MfUmB8Ql0CZDu+g
	e55hYbCaEsurVCyK1K1+fipwFuVS2eFHdSFRHKspXoA2Kiy94KGwAL3kvf5NnFCV
	7tfHhsJvQsrbNTlKX+wF8WFfz2xaytN4fwI/UsjIb+/KFD/3pB6ZO0uH5092opwG
	UrkG2Dd3QzByPjNHRzPNnWLyHyHDqp0EsZzJx6yUnXMd/HovyOLWGTHLim/sUN07
	7LUMtg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yj7dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:46:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9547fb7cacbso932553385a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361211; x=1798966011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=CoYH3WhtQDeRbEhOXX82V6vNgTOcxyYtjMhCNpgsTelYcZC6G2YutiIRc3JRnmVJ0p
         BdqwnyXuHPg7XrS2VyrqryesF6RG8gL76vvvOvG1gFtO6GzUnpEzaaI3GG3H0rcRiKYU
         m418qP6aOlijsq5vhnl6LpbfMWjoRujie0W/mq38qa+w23Ysz9PvSJ7NJJpN8vZGG+yb
         IJjknbUpGfZWjvLx5o6knEPQ72Lo4AOlGL530gA0x/SRkYcqvEjWVyVLZ75Hw9hnI7zx
         NH90k5lrzo2FXrmOehnxm+7Pwwt1AdlTo+v4zGBWeFKfb9oIHhqAwqKbvgDwKTG+5gHR
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361211; x=1798966011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=Ngh2j5d5B9nCo2mXzHR+hz9WcC6isZbQLrvkKrrlQnIO61wbsZA5ngScO4Hq5n0qFu
         HgSOfyA89W5BwhLIt1bgZfGp9xDNv9bbNn19lAzJMWXj8HozlIlfO3pusHLTm9VNHi+u
         3rJlq9YUr7MyJw76VUKVhCERKPOErostm/Q7zqk5AOYsV5MJdtkc2gJ7yBeL6epB/xIK
         lGL3pzuIVbk6TbqEHJ1GgSislC0vHul+BVetWRXmzMViNl2B3/ND7dBalBJVNkC/QRtd
         5yZ+4cf3nv22nLL8CG1A90RovfzI+uyoQDsSFbZ8ksAHflaS2ZhT4W8pS0Bv5QEmp3o3
         qrDw==
X-Forwarded-Encrypted: i=1; AL+hErG+W8kwBlaTRjOSbC2ihb3W0CayQoVYfHyJH7HgO4+8jB/sx83HSt4cEuZPFcUCpkVJtaath+nnWwMv@vger.kernel.org
X-Gm-Message-State: AB4q+uG+l+3FwnCSOIFTGttt/o+v3T6Nk6xALrBXvm3r3jg7eveNNZj1
	iu/mpqQRsaNVASohGcL0PTGC9M7WYo4ZDqPynz0JB+/wa/dwbRp0qTOxZEyaSiW+opFNen4jhcJ
	dTiuDtk0wX5ZuurYQedLPjPp7UMKDx1KxsnTOO3IrAm9f4O5E2Z9hqyeOOw7jpG1u
X-Gm-Gg: AZFdTZckjmOakcPS+B4Wjaumuhr55GqXOkAEtmxV5mYtQ4vXc9XV/O2wEx7NE+W7rjG
	IezZ8QlFDKD0aPvwnOsgKloegnn9STwnhmEjKnnyaG8j7ElycG6fAVGjru+XY5bTlYETNqt4WCx
	aBBRMbaNLcB1QghWrcULKrSpdqM/XZEYl2r3kR9/1mWMEtrq8CHNCqfUs+2kZSvW//SuEzDPDS0
	Z+/RyyN5snRTHTVu5dd8HSo3Ra7K6xIU4Bj4TJXxfSwK3gac8zS++iB+OEygLveHHz4f+aqaOSa
	LL9x0ObZTFhfrLHE1w+DQIqXIHwaS6XyvKXGmqMKYZYZcLsucuWHkc49m9Y06VJKDOcQjI+eNfa
	ZIA+/aUyMfuEW+kqYzEeUqVqdPb68Oq/hToeJGLDlYAXvimoVpd2tioIQbjkcFHVC0+n3HmM2r5
	HHNOS0m4s5BExzeBYlv3R646lNdPf+LzfI1BpYDH8gks0VWgqfcjDhr8VEQwUZ5C96cE6SX2O3
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011562485a.10.1798361211198;
        Sun, 27 Dec 2026 00:46:51 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011559585a.10.1798361210646;
        Sun, 27 Dec 2026 00:46:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:31 +0200
Subject: [PATCH 1/5] clk: qcom: branch: Increase the halt check timeout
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
Message-Id: <20261227-sdm845-imu-clk-v1-1-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wy80D1jvUd0fBNBE13lO2p5+Sihs1I3BVB9ldWILTUs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBr+Pqwx8tCSWDpwVduMpp/6tfASTPgB5fJE
 n8qSb+InoCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQawAKCRCLPIo+Aiko
 1SdAB/0ebKEDhfgbnOy4a7RjF6VP+2+JTEGa609cHk3/3qtebKUGW4QMK9gRCUgZNLaZjWGTAgo
 iqQ/YmvorgzzDW+pRoK7qACEAejwoJhQ5i7O7nfgwcOV5VnC7ZLIivkgWWm+C0fM4BwcVcRRHgg
 zwydQlL9jHBddFIEqxKWtE7Instwoe9PUJuc+FNgd4j1JD3OoKEcbFVxG4V7GXWPfPbk/7XgjcT
 FF6wZYgu0i4DGV63K1zUFcFN78T8XRltPeV/o22zJs/N/4bNQUb9dtcFLBPrV18ecPYKEE3c8t2
 tXOx48iYcvXXtFVvrKhngCz86mIYITlcySBN0aDjpITSZy+p
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX0iZT84q/Rb7b
 CSdDVijMv9WN4yvkBEHMFL4uRp+XDuVrizwPIso/VN7fS3Te5ace0a+rg6bndp1yjyG1Oj18t64
 aenMAzZLK2SfA9w4PbCC/YPukhlHyfk=
X-Proofpoint-ORIG-GUID: chVjpfv3UUb6RXuOJyHPwtYmalfrCo-A
X-Proofpoint-GUID: chVjpfv3UUb6RXuOJyHPwtYmalfrCo-A
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b30d07b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=heN_JOt2asBP3dJDPmQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX758j70du+IOw
 inBU2qcSU1L+TgTTlOjcaAUnbmgUIxJHXjl7eZKc+uwQ6k5AzTWIY0YpzYb8GYXwfARggahw9c6
 xr6+L+317QGZNliK2cVq02QDat6CTN23un6megX28+KKtWe2GKOQL7Gza9KGVE5ndTnD2cmf2Fh
 LsT16aGIDc+nFo4x++vvLaHTGqGekxkoB5OXHCYLqgGDc1l1toBHfpWZ1x19YK47HCkvKEIyhT8
 JNonnmTxVagPoF6iTSylkhmIkaDJvKVBkNT4DLlV+MGC8dxNuaMA2+szHjNCemPoGTAD5i9Noyg
 FfQLcAx8aSXihfQ1g7F8/xNHHa/uCv/K7iybjOlQeREQeUl+EzxwmBqzDeP3zFArrmuJyo4YDwH
 jD8LwDYaxArsPc+eY8M+c/UCIAhAbFGol1aWGoZbyuT7zX6HhV5TfmggnEkt3tAzvBvz8RXSOlo
 ENPG0W6sBn4DUGTpwgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

Enabling a branch fed from a slow clock can time out. GCC_GP1_CLK
running from the 32 kHz sleep clock on SDM845 takes up to ~210 us to
report being on, while clk_branch_wait() gives up after 200 us.

Increase the timeout to 500 us. The downstream msm-3.4 kernel made the
same change in commit 20ca9d193bec ("msm: clock-local2: Increase branch
and rcg timeouts"), noting that the switching time depends on the clock
frequencies.

Fixes: 6e0ad1b6c1c9 ("clk: qcom: Add support for branches/gate clocks")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-branch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-branch.c b/drivers/clk/qcom/clk-branch.c
index 444e7d8648d4..acca7a3be835 100644
--- a/drivers/clk/qcom/clk-branch.c
+++ b/drivers/clk/qcom/clk-branch.c
@@ -77,7 +77,7 @@ static int clk_branch_wait(const struct clk_branch *br, bool enabling,
 	} else if (br->halt_check == BRANCH_HALT_ENABLE ||
 		   br->halt_check == BRANCH_HALT ||
 		   (enabling && voted)) {
-		int count = 200;
+		int count = 500;
 
 		while (count-- > 0) {
 			if (check_halt(br, enabling))

-- 
2.47.3

