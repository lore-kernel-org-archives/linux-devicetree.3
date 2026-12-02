Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215842;
	b=vizBw4pM1KNGKvWN/Z/VWpQymBi1HE77l9e+2NFU7J/rZkbgLiUo727TW0xVzsurbOsQ
	 fZrTUlFPui73j0fR6aqYNtsvgGdYylB4qS+LE+tkpxriCDTKDwEuBs4ROj4EZSWr4j0p2
	 37WVF/smXrSwa0FIlbYWinHD+hcrFlv8hR9DeoO9ecd5FpaAn90SrIjLtaszgEWnpkDsa
	 +8d4PTMiLr7maGSfQ1stXF5kOEH5HL3aG/bVNtoSXn9DCMcS9mIsysa2OmKYq30sODYCC
	 wjEpoB8Qj38U2QiRGPuUnXc2Uk+wpyWgmHEtyig3n/GvNXbmG0rpu4BJzAHtUW+6K6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
	b=2BXmmjdTlJRSIX55AJ72XPRlY+3YqhIABW85XC/RIqUBg7aDj1MduNuqZnMrWMAzF1L9
	 zlVmkhJQ370GEUBfThsW+VKMPbsAEhv5r9evkvoXWOCMD3pzZ8zaHQ8dsjWhPXlymcseP
	 IDk4CypO6ayODFeI+zwNwCUM9XcG2XKKzWVhi3VdpBMR7cOsPwG5q1CXl4LPIfjqMRiwt
	 H+X9jdjX6z/tmAYDDj+f9caU3qyY6dD0XPwV1TS5Q1kr3wG/OgYUkucgLFG0hO4czJXib
	 jbtYetDvHB+kjXXlNha7dAhAQefjofY9U9XqKHUE0SKdNUUqqGFVMiFzqkfy/RtjpKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fu8Skx79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTMy1mtG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539B3606A33A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539B3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fu8Skx79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTMy1mtG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAdLA361265
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:50:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PR4L/5Qn8ea
	xaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=; b=Fu8Skx79PI5bokiviu+bqgVXuo1
	di2+eI5eRaRyq0fH+G/IMtoJOXQFp3dDGcxmPCLMPOTnTU4FaHUxcmNfCcQ1V8tG
	DszZ4gssOzMvMOe9ALtUazH8OtRisisYsjVzfCBeBzDuuDksAyJL23UbRhuOiO44
	yeu8KU4bVEmWEOOhJxVrIEdDlpgFj6o5lxvhdXVEO44PhxWrDN6Urs6vhY8/gG1x
	GwthMLPb5LCVdLsQJUmZKypzEqF+O54xhU4BUqA2a/kqiCn/tzOw6o/sdYuAzuOk
	ibSzM5aMfmwJCCYSGfidewTQWCZuE39nWPQZIn2fMElcr5mANwgwt8FuB5w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y04uu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:50:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8c5408e418bso9540593b3a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215839; x=1796820639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
        b=UTMy1mtGVEfPuGp1usx7P2YKr9E42iu6QtSgQ9T2Eg7DxkpKUdTdEsKI3LI1GHZvRp
         qkog24du6kbvMqOftX4rOnkgFcAgX1RJUfblp1mHOsyNQRIFX+PIJeHntEm5GRVlZmol
         Nhs5VNPdCOJAOyU/0J9oerrNnLx+5/LZ2WUSPMfjWDpYoHHXuPR+nHAvYVEgkzM8lR3v
         iQggaFOjFaMlfe3xrLVsZubK/q7ph+LDiGE+LaRdCFfE8keRFtQ0lFmoGDsz3Y2bDD/4
         dBpzuOtHhAKXfPlqKfXz8i1gCE8fcT4lNjbU1whIQuolHZRvXWIigk0/XGI7lmIRfXXL
         vPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215839; x=1796820639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
        b=xBujWGcziSMn26WOEAD2SafCLPe4HmACMIp9DzJSfGouZqxRjW/0f8xsCF0nGMSl0U
         xD5gFXM9FfyFVBNpDRq6rDKDXNBk7p86x+D0U2dQeaCqahGMwmWSVIuR1ldbP4izLRjU
         MgFjYPPiWqpo9uqzfbw73A4e6zjD+DzlxsYS3mPl1mrtankMbj+kAHXTQxzjRlmqLIkn
         e2qK8iBaVjofJybU7HZYf0mM9hHYJO8bAY58033FxZgdWClaeflae6kYsWl2PA7SDz0z
         OoJf+9+BX2FWldD/tV/DuFVeie+1EfKCRNCU+eD1ClaJm83Z9GHGvn9FZiixUE8i2eW5
         qI6w==
X-Forwarded-Encrypted: i=1; AL+hErHEZL8H1OX27Ecl7U7WCtuPwX2VLQ4zT3qz3jfj63zmlk/M0I/e89kX2OACsZ6IjKhzE/M527LfAft6@vger.kernel.org
X-Gm-Message-State: APuU4Z9PSbwOkD5rw9TOuPyQtgTEbqb3Qb4uFTvNTOEyj/Q0SsQMtlwe
	B7k71c9ZGYor71BJi5cgAzIlmapoPcFxzlrpaHdI/KyK+1KHggbfrfKzNkrT2u6ciNbJs/nVLzU
	kJQ2YqwNPy+3gLfMAxUsbWLTpfDAj9YWHo9VaJDTIZf7bd8PfJyChoC6ke9DmfXRS
X-Gm-Gg: AZFdTZcWdtksf7UoywF1BRqJuoc089nSyvbKaFEClsfzdqLZK/G35oi+K3B8SzRGUmN
	FSqAAN/asIt6hi11UgEg/3JHB3OVWCt2sOTSgFni0YYF/j7efnZEDrmteZBKqQRZzE/TVwifZLg
	dI0Ka4yh5JLHr29zID4IU2Aw0rjGBLMfVyjbb6/S1csMP5S48V8uJrZfKi62XT0U+5fBmTk2v9B
	o74ZkEfb5REfoKGKiNqCxPgg8d21A5+i8icTK9WlyOuue4BMQYQifjAu1yn9Z3oQn9+0O03cuXn
	RHLkHa5G7zMb2F3OLS+b6ep98zuuc2mKQwSF8UsTwe5VuFjDC8n1ZgvT/SZ56+SdFhfB66sL1c8
	QA+RwmTLR2FDVXXXQBST6hxUZMINxyHuk3kgiMqtiopEk2Hpm7hgvMx9gpYfMXRu+35s5oWOO0X
	x2J74uTfKAEb0YgdkI4GrO/9n2D6TZeJmXPtVZHhUZon7dcLc7zdjzUKA=
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr40550662b3a.17.1796215839307;
        Wed, 02 Dec 2026 04:50:39 -0800 (PST)
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr40550633b3a.17.1796215838834;
        Wed, 02 Dec 2026 04:50:38 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:38 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: mailbox: qcom-ipcc: Document Seca IPCC
Date: Wed,  2 Dec 2026 18:20:29 +0530
Message-ID: <b0ca11ef304c284dff73c28c0a4078f666e41fe5.1796215830.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ZUFrp0zGg2iVG09efzbmdjKCaFChdefG
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b101420 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=xYG_7k4BddAoolkOkWQA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX/wTetH7D4j46
 yBp6PHjWSZ4sPbTAKgpx9s/Q47054qN/s2mWVAl5cJ2rBqGbKSIQB/jNvwgRfbR5m3nY5/L8cfq
 7PLFHVwiZKZTdbu6rZs63GjVevbKRCnocMK/BbTyT9Cxz+MAP998xhdKe53WpUjq7+nDudixiwr
 XmDeOcEjDzP+62IB/fLtm16aUQqSgtH/JQY//y1ZDF5BGwS1W7SJ2BdjQOi9GzWTdjbCR3XyBXc
 sSUvtTu08L+k6uD/x5RW1qvQPMAOMQwmQj6a6A4YTkmIqtz+CB7Y+6RNSjcCGmSSuHORUnjA9l/
 Xagn2lwyNqNW6UgnbPjOCCTbTjg1mE+8mgpdQ+HbCX9T/CGlE0jFdjkNyyhaa4d6496yzs7vXoi
 ajMGdtJc7w/NVsIXwZooUq34dCew9NB7FMYeBchb905I5G+KOvgsVLSRksCwyXhMmix44wzjXFk
 MiOJqRpUJAiMT9o+2pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX/XyAoIsecNoo
 E2qRGUdFeV0t/DWxpoGO3ebUVeGIyvBTtbEe/fCamOONoBJAYrFgObUI2Bg5lzTLOvGRHyUGB1Y
 CUwk2mC1fgXrNpkfYWiqsAAimuPMN+Y=
X-Proofpoint-GUID: ZUFrp0zGg2iVG09efzbmdjKCaFChdefG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020051

Add qcom,seca-ipcc compatible string for the Inter-Processor
Communication Controller in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
index a378fe8c7148..5734ac79024b 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
@@ -39,6 +39,7 @@ properties:
           - qcom,sc7280-ipcc
           - qcom,sc8280xp-ipcc
           - qcom,sdx75-ipcc
+          - qcom,seca-ipcc
           - qcom,sm6350-ipcc
           - qcom,sm6375-ipcc
           - qcom,sm8250-ipcc
-- 
2.43.0

