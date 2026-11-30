Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074476;
	b=bGpZSQn4Mlh0Nka+a69s/IQZ8lL6GFYcXwY2VByAGUWslW5IcE4g1vg3WzTmX/4hRoEZ
	 RUVojCdCuolWbR7Br3YsQi8wzABGi8UqOdfFEqpOtCEOjnM1GyxpuepbIgIad4jQqqZ1G
	 3noO3HUG+mA87Bt/Zc/L9vxdaURyzWbS/iJnOFh9GRQVjV5kKUdwl6RQqxL7Dh+gOutj/
	 JeruZyiNcHpXEkHqEufLzEK1kDpNZaTJEjwr33L52jFPzxLjalewK6/jqZqHXyUvMsrN+
	 sI6haxNMvJNhTP4HDw6/ZhdtPupd8Rz0hE19/Mczg3mJvb/gaR+X/CeiLnkpUvs4X8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
	b=o6n4IRysOVcmisJEy01ZEIH4kL2F2/qxMiS45RfF+1YaOmOPuN+XeMXWYnYUuh1ANcZe
	 aNddU96J6fb4b4bYfXiXWzpwF6DOVrQ+C2+U6m1NcADMV2G117VnYiKLmEby9Q82j5AJE
	 u20oiVxWqwOR7GDhBnUFvb0jlsXnYA8gMMOiNMd3AUp78t4+nsriqJ9fLfJAe3q0VvWFb
	 YppUhYZ1xcYXq7Ofc2B3WDnEWu/6CtQcXuOzK0RZSKE4q7jUpBZlBCehZLx2DJYCusmfF
	 cRHzMPWUBzH+B7BffO6MFWAwuPOeryjFImMAk0QToZldvVGKFWSTvUvn6fHrP5Jkv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0mtmlTN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82DB606A683
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0mtmlTN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQGwO2820277
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=; b=auihmpySL+88vAJp
	Xa7a0UpoCEKtXL1PjmukUXFhuzulkZ3JBZ9vejtSFJb6mupdiF9XnPKMbM/qyLkV
	n60MBOC+nqBrStuHH0xUtDEDMB6VJdWGBy/LmVvU2Rh/CHF/25kAJO4qdn0QO2s3
	s40Mc02bbSPCoidQUMPiqETtsOWmqWSvXJYITUPr8Tquo7uIFRRTNyV1uQvY839j
	KfAPfj0Vzzy12BRfkcWlLMLtwYNoh9KDIQI0bRQLbksrQWFAzDj4b6Jy10ooUlZf
	8jAx2ViE6vPT72ZRNsSzXy98JqbxBUc+mklQGXhFCFrzj+nSSGRVKDNATqTtx+Od
	8P63Mw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtqqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12906869eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074475; x=1796679275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=e0mtmlTNzES/FSQ0sd3XIDnQJhUUoUHmRCyRzJbF7FPM46gS6di8AhFvDkKn9sryZr
         1PALOPHmc/hwh4tGuRP2d8S3xxaS0Td7Cw9dYD5qsWJiAi1ZWbNyv1BvDRBcyMc8OJx+
         F3csvhy5+SjK+edNLygEagvJyuoxUTnmc99MxEfYTAOhcsg87blyci9uPgiaKuHRpm0T
         e4JdVoG3MCoaZE9nK/5ogCWoAKWcj1HhuLRH4RX/V/XwSdFGgB1GppLsbwzGdl+7bUbz
         xiESeJ2mZwwQwpyyZ+fhd029j78v4chO34cNDjhVDNRyf2y7/yGOTP7jJi9k7MGdZYap
         vH6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074475; x=1796679275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=G+KMKOzCROXbnts8bbDAsi8wfpYdzpxxrpkpz4m7D/so1aDCt8CYcSsemjJI12A3C3
         LPoyDtj4H/dtT/VJ0vmNZl+HRC97HFZbPEp2/f7sEFsmWCllZ0CZ8ZLAkOsYzYAbzUrk
         Lt6LFoqRtJLT8rKliyL57YKdmSvG2E4kcHUZWBhmL601mD7ldW8kDLYu3uPQx6pxrE95
         M+eKN6y3TJKU7ttULDmuN34BgwB3wkmHtrH6jMAsr/FNrOnT0cTA/lUfRMXvZa4EBnZd
         kka1uE+OvdQ4H9WQtzY40tjQ/+9c/hsf+qhT7HCBjyhfVsqbpTsJl67eRKyyrGflttz9
         cJQw==
X-Forwarded-Encrypted: i=1; AL+hErGcMYHXNHWOUt7BlplVjMnRr5bTH8tCE/gQQf9lf4iy87/0I4LLBbKGCvIR4NSqbo8s0fh8+/BDoj8n@vger.kernel.org
X-Gm-Message-State: APuU4Z9byhK4a4YC3jBw5Gr0qJwW+fzMhUVj6M1f8Bw/zwQ3ILRNU337
	6hZi9Z7pOSE3XlzB3+/tUvZEFbRRqyTTSov+YRbj+9RL3vFqhUiug50FfZpj0Qw1yjHCeaFYSb9
	yLeNRF+iM8mvUwNr23T0zcaUPy247S9LLArTEQ8+9gz2aOrVXQIrTnqMcn/au8z5B
X-Gm-Gg: AZFdTZeNTRwjSz4990w0o32g2TN25ghnfhCgCPGBgiSY0Io9v2orXxkM+18mpB4vWnb
	ySiXoQOyLTp5uBZidyUXuufRDsGHn/FMVZqqjRaCUqOVarTd6FFiZDHlUbqVwv0Jk8z5CLza3Gb
	3vElGog42vEEnXbUfXtTZiBJ06dZzovmiArUrarHZf4AO2NxofiuJSl3syw3XFjPawG3GTq+5q3
	LL9AJVMgqz8LGzNMGcxf9L+XU18XW/hFrrJvH8970Boouf/fH6GfSyFj6l7WKsTDy9p1E0FjZxe
	nGMX1+DeHO/YDC+ddPZT4ac0TWTtDqYXpopZargOOf0v8tDl5JtRRj9K7KbDOyeIk40bQ+1A8uQ
	u2CQDi31BKkkB/ALaMpgD0BHv2ftKn2bwpx99eZSOWei9D9RfrIY0BWBbhDUq+lzjry8+nTsN4S
	eGePbC6YxcGg==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202911eec.5.1796074474503;
        Mon, 30 Nov 2026 13:34:34 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202886eec.5.1796074473988;
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:57 +0530
Subject: [PATCH v8 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
 version string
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
Message-Id: <20261201-add_shikra_support-v8-2-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=1112;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=SZb8f4y+c8VKXAmObSVzyBxPR3uylj62lbyHSZIa09Q=;
 b=Pr2xK4DPYvrLC++QyBsKE9SL+xPn61YJaXGae0xOJLbFmMdBMBtrwxNFD2CvsElgTePZ8bPHQ
 DFE6Xystdd3BktvGnMIb+Y88dTKzvcKRUfPPD8iKPoyp9JDznek6UVK
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: M0eHDZGUu4x-KKTHgRjRpf6s9RxDXQwq
X-Proofpoint-GUID: M0eHDZGUu4x-KKTHgRjRpf6s9RxDXQwq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzLEsKnsK3SQX
 qU2IppCQEK47bC1TVyo2PMX7pHluGBJHTpq2KWYuDYyVIGTnkb2lw1hvpYIZLCnHSc428yQXgvO
 JQkFF+GBUbcxcLrBUwpLJza+t7mmUySruK7Z/amCUrgLNfvlEp/YBqm5meLD0j+tEbdo0pJEFMB
 4ZanyRmd2wVzXQffFF7cMYymnFNmmXqyAqZON5hb7gdSbW28mj4EMtYVJZILU7HOMKIQJMv/qyD
 f8+vX5fs+orlrajhNpvQz4x4ic2BacsSUUD8H/AsdYOGu0cDsGG/5x2Z7W43dAjiu7Gp3ovtse3
 bBxj2z/+gRF8i47ti9R+iFErSQPgEM9b+zRgVyQvcSZ5QjiV/ldBPz/rjdhhk6oHMbwsbo4CPHy
 dZPA/67mZbJtBBZzRamJLMMzd47jTIUzoTFYbTREI5HJ/ZXw2ujJWc4Im/2kXCMiGeF4X11s1Tf
 DYaE4HIRjSYx5z74oYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX97LN55iqB54T
 nyy/PHLsQlAvE2Lkz/3JSLDvL4yKywa8zxflr3D/z1Xg8TyGFV+4o86Hol/LnVyNmIPrJXzxZBX
 ePyl6drHW8iMBCrVcJXHdi0xQ9NiZfg=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0debeb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 10ad682019fa..573b2145e1c4 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -68,6 +68,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.7";
 	case LPASS_CODEC_VERSION_2_8:
 		return "v2.8";
+	case LPASS_CODEC_VERSION_2_9:
+		return "v2.9";
 	default:
 		break;
 	}

-- 
2.34.1

