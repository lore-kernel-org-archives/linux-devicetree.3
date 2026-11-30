Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073801;
	b=phvxmzmSsAscQkZVulpPkdh8ghClhR+NByudiJdUTsVor5POQBKi6BauRGZlg1xIyPqY
	 gH/dcMYqiCyngQN/dBXtgWN2iWGkESotIo8tPNr1BjYxgNS3XtqeLEk8hKjdU7dIwtYNw
	 dphmsSqCweXo5OZ5+/Sfz45PbBXGmdK5NQPt61NfmoHDZA9Tp4T8sBKvqG4MZmHFzVQsc
	 LubSQEpELy5rdCnKAA+kiAnEfKoHXRVKitjKTteLhjZ4Esqit0s5oEJXr4vy4Eh47Bed0
	 FSLXhvqv/kavx/Ta0HHDV9wGcBUiK7FZ5h3WVoUVEGd8pxJjZ8C3rxicopVuLEtQSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=pcWPBMdCTKbaU1J3rhGHPybKzdXase4f/PIjZ/TB5m/C/ZlYwMKiZmojLEBtaZr/uGsI
	 txhydrrNeJ1ChcrCfKpqDRYDcea53PiolKIlP5UWPeQnPvyQhtGiddE6/umiSGJnPZ6Z5
	 4vFXE5OORQrvGP9l7AxZhqCpVKGrJHEZjAnmThuMQGA2AbjD+qx0UdLV8+s6wloua9jUB
	 4aZNA6ItihgZbPOv2LgUiyOtOxN3QCtsRPjcTrqpHhrlazQEN62YR4VkJts3fBntRt3qM
	 nn30coNiSIDZmICT5HmV+HtswbeNunLSofpj4PGoRB+4k7n8Vpoc8szGCEQ7k0vuBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUvuA5OY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1CC606A6AB
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F1CC606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUvuA5OY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwcWs3812189
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=EZ5IcVPimevlvxqcwt6YwtGNH/k
	92kFHYmThNOc1+xZet1CQ0+ZOlMDOs1y6kGmqKX4SUzwesGDrBsRInmLPdP5pAx5
	q4sYhhbY4YD9Qv8uibATmPKcREh4n6xFT0/N58mOsP8kOI1Nc5f+xS2d4C67yNhd
	SVGc0bEQbY5FJ4WOm95eop5UTaLQuoSNnkSpz7CFYb7zxT+AUfK5ynrURCe1gX4J
	EgwlX2FYiFnPw5bhyPVtjZaOvCEvjkOEoVP11juLsLYKF4fuLuif952PX+ZPrsla
	w2Zi7+DM7FcLR8q3UeJKXhAoi0zrWFt2Zjyncf/zWKF2yjVgGcenvUVfarw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2hk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ba5fccc4aso106049541cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073799; x=1796678599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=TUvuA5OYU3KEAo6nq4g5UoS66YzIsLXPWElEBFMSYyTQPK1BRDceSi0rstH0BS+Vc7
         ZKv1Mslt2qznPyEWdJxyadz1es0D5Vs5Xxj1L/ZS6JpNKJIoZGyFhg9NNagEbtRlY3zz
         +YvpHv+adqCczdPix62vxmjhMi4qc9nLGhoGs2nePFGeD1CV60YH8MuYiq0D1hqlPSDV
         NhEQquoVe0eLpyzCAxNYPtMor3A08ZON9u7cszlf4+V1nNsOZo/RrLxthYVhVB0EGCEH
         G0qdg/q/f5XNnhGbm5c4t1vyYDDyH1URgHVDQ4AvVYlIAKMST79Ajh5qYwHDgghXqxRR
         H8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073799; x=1796678599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=i+Bvsecc1lhlhF5tKGDFxQ0POpch03RHOKgmLhR8xGnlix7FvdSvgM76robDiTXmbF
         u2TrI7QuHjzYCV4pxIlCBtwMnifHN6jRQz1hGaOPWv981VhL+QfjRFnW3BXZLzCylkyR
         ZW9YIhz8hNtZ81epl3YSL2nJIyKPAaCCg+AdxODqZ1xafHyPFYSH4E5yzRN2iPxgy7gy
         XnEElq3njBcNwPU6rbpv1579QIHNCSVTmBSnaow/IsStTrJt3xpzJBYEMfgm0Ec0a6rx
         rS8Eme89Je7wORh4IFNpDtM0+LqPwwN4UpwKD2QN0xJsAubmT+DT/JtXBsNpXgWa+fw8
         +cqQ==
X-Forwarded-Encrypted: i=1; AL+hErHDc/x/pf8UzrCM9BGzmxjynEmZJVKl66MmJHzZwLUerR0ZIBYrLDQoXinc5W5dlJ4lkhJ3nELKrqCP@vger.kernel.org
X-Gm-Message-State: APuU4Z/OCTT0nVMEXCUaJmEI/tLcJWG5fp8vlXQIAuiSvolDuvOvxFPR
	5IJ7pRUyariz1YXcjmn4j758d3w8evtDYzeDord51FW8jdlbcJxFxxvSJTFdscJDq3CAj6tutD2
	N7ycysnqUJATkfbv9u9o9MOPAwYNPLm7lnzq6fwXcyw8RWsyb3A+xVovfjgfDonEd
X-Gm-Gg: AZFdTZf61hPejmGk1FryZ9fjXcWiqO3cR3VKH5fjVYj6jYoiGExw7SwW3sPpc2KvLqo
	NCRnRTayroRzaObLd3qh7fk5Gp/21qQRL47J/LROT/iSahFBlqmru0AZT//4L1S0Lugj1W3EU/7
	+qQ1wbujGB1WL3U+DAQLRHUbb0MPGgbu66mhv99KgL7ueo7nyTGN2sTeoBV8gCednR9yQj8DNOF
	b8ux3G08+DM3ZpUKMhaR423DiBwpjeZA4CJULLF72S1cp17LkiiL3oTYOkJtvh8kyMLrRl1ERes
	Rx4xQy0ZdCmigkwgQRlEhgYSMnJxUPWyGAeoty2kYgAMhbIJfuMp8QA+UVsMsNi9M0Kk6UEHuuZ
	Lr5VAuyM0KUs0NJwPPWqFV0+LuR2oAahGFDV2zi90jvhhWsc2+BikF5U6pa0stWUQ
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr6818085185a.29.1796073798780;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr6818079285a.29.1796073798275;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:17 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Mon, 30 Nov 2026 21:22:39 +0000
Message-ID: <20261130212258.7376-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de947 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+WTTIEAXDHeK
 hO7zUGYVicvidN9puLXNqPCY2EifFHgGH0Kz9aEpJHixbhx5fovNQVNljCeVr/NG4d5zLA1/KuK
 GLujJOobwpGntBpHecGLAQwPtFz5+X4=
X-Proofpoint-GUID: atNJ6P4d8XIINOuWfsDZphbeZWRgN6TS
X-Proofpoint-ORIG-GUID: atNJ6P4d8XIINOuWfsDZphbeZWRgN6TS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4D2Kk2sEoxgG
 6N8ltAfpb9MMxEifNGL/DC6EwAR5cYBTgTHEjfWcUngAa6vK2aLqmK5v/fgt1XiZJgLitEfuR/7
 6jZraBOCVDxLhB4KDjO6HQYiZTISo23jv6cQT6SZjRxhLlYMK7ePm8zfh8fSiiusif/ecOUMhW1
 1cmTCWVe3ooJiQqUDyBhM4FtRiopjo1TXrs4kTf5U7S+pCbUhCc1T8MWoZq3JwvT3rEOGwDOmhE
 Daf8rkCjTuRcfej2QG2k5xLnuXj+TaEoc6ysTk5dGdRx0QGiCS7fV8bVOORtpUUp21r4GP7UDyF
 nVlf39dyyRS5ImMrtF2dS74kzzzqroxNmcU0RA8veSZ2Fr2s4Xpp/lM5K1FX94zTt6ghy8YxUj2
 ZVYNp5LE0xOYEVO0055T7qklnYhwKfdIFsxos1sm0G4yymkp9Sp03rMybnplmoJ6hceNChFaOx9
 7Hr4OF2y4Afr8wt3wjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

