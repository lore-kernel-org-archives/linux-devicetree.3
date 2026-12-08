Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734990;
	b=awVJpBEXAqVNPNyU80L9sq/uHtRLXrC8sUvl44KxVV5BU0KmKkBp8ycS7js4PTLDQ/jz
	 nEMRxNQ7mxnRmVYJxi9uIsV5xwcRputGHZHmPycgqnTBtBKnrX7GePDAWuhdx6AyGgvsS
	 kTesDH1SYKMt6d+X9+/sZuTMr4Ruit1Xs8hd5CCgWkpu4Gm7MkfG2k6dnoQ8W5GURkqcz
	 dghQrnGCGOYVlmfkqW9ILpfV89GXhZpLODP1rhM4SfJsEF7jkAkNVSUs+xlW+4ryFfR7e
	 +fuA5YOvqiZ3L+p3LB6IHZX6fTgVTmudWvqZ5uH+CojCiOxOMYcc/pK4s1410DEWU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
	b=QUTTCaG2OWHO9+nfIjVImLk0HM6mymB3Ae3QTy451+zaK/sXkkcVV+ufafqiF8p6YnXW
	 NfnXzNC5CXBKILBbHP9y4a+RkJ4DSB+EbXKcG8m7Ys7FNR2z3VW9FmMbYJXuNE9k5/XMa
	 nqd7ibBA94BAOyEjIipjnhCDN5zGXOkebFPCOQaRZmZgtOMgHGto1H5Sqs8Kv2p1v5DZY
	 32gQZPUcJM56sH6H+BNKJdLeiR0ERLIT5w383OnqkQOu4ybbK0ja4Dlmvd2V10WaQXXJT
	 GDHH5luDFuEBKzjyAsm6ULJiItueZyfpD8+xx75quZ5ToJj5tTUg9hNQ5RdFwxuG1eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FdqM3mAc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWEASEeO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90404606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90404606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FdqM3mAc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWEASEeO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQOSH2188713
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:03:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SF7xsTpUciKjSHeUq8Hbqqb2
	Suo27AGTEpP6wvprG/s=; b=FdqM3mAcqPXcDj+N3I4+8YK4HPA54VvU7tiYn+p5
	KKiBXxz5mHhelE8cv33Sjks+vT1FX14swdDPEBYikTKG/q40zl9m+Rqg3zNPACYE
	E4EQmaWZPry3XeBDMMWDvcDtBljlvRQYohs8q5pJGlyqExtA5T55uXPkkzfgZwxx
	pKcabj/4SsYfT1ndVals4SNQaznhv2YB56f3XYzqQKIIAfmfGXTc75s0sS15e812
	1I2WpL505v6gaM+Gopxr1qcRxfuq983gh9d5GurCXbQXerOLPbKLj/YS2k8TG8EX
	6AzmVW4jqYu69Ps+/lDQQYwc90praI1EBjJCosaLis+ACw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9nyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:03:08 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67ede27565fso6904228d50.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734988; x=1797339788; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
        b=DWEASEeO1cb5iPp1Vjj8P/vnxRTvpv98jpsH+aLNkDvVeyQ81nZyzMUM7Wverk0Prt
         F0baI64+YX1wNzl+BfbDE9IBJu6FtKlng7fDtke7zP0WjsL6gDNpsiu9dZ8Dbck2f8nJ
         DKWMLYlXXZ1BwCUDRYMeU3fZT+oIM4xlERiEelycsxr0KI6cagklvx5XmzqKcggONw3s
         ++UKrNZAr/jFuX+TRHmEMoqMQAda8loKPrSKivzHNNEMC6FA0tdtvYrWZhvJXJ/3F9Li
         jMWQ6n3iG///CQrPEm0iC4XKSgsiN0fpgzqUF0kZMo/fJIbryRxhI0d6zj+9RdpxFDMs
         ZohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734988; x=1797339788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
        b=DNwcOOunT0WwkYBMiR7vFTgNmjR2pdITaWWZTBZk5sOt4YtiDLu29nYp7v2XEMsO3g
         xM77uBOdjpiERJq5HmT+qgkTKdxvoEWlf3gSx5jxXFstj0SflP6jMzkYGZDNtLV6x/3p
         YtopvBD/S3XtGtvbYSJ3zEN12pJeEGcdPuHqAi917ZsLgfFm3x1R4HNg3/YfqRKZ/+ri
         2B7Vj88A8xhfr9UHj1NlbDKiL7c80PcFr2EL80Qa+CL86ZNfx5l53jbwNdIV029JJQmp
         gkiJUq3YmVQHo4kiE+hkVfZnbxWdKTXz8oRYTh3MAQNGowmGoHsojomEgsFAUms7k7fC
         pNEQ==
X-Forwarded-Encrypted: i=1; AL+hErE+ftgxA4Gj+3Qrx5ZWc6LA29DHitCA+D76VS/FuPvphY3KmrurG7HCJmqcOyMEgoB8OcW/JbdXoedY@vger.kernel.org
X-Gm-Message-State: AB4q+uGa4R5eKB5LnrA6VvCTJei36xtbBtA/U2jou4CvQHkS4KdgF1Bh
	Wtra5RahcBY/MCT4ngdAIGi80Lr4OCI7LGHQLoSOB+8fC0O6N2jbroifI3EKnlbqZzen7VBLTnL
	+k8yAgGC3oYL9VFThDsarXeWXrMZHJVGDkdrj6iWURqCzKbzSeV+D5H9Sg1M34cyj
X-Gm-Gg: AZFdTZfcXwh3PNi0jNfg505yu9ffgXUBqdtQHtJUOXdS02uWd6Ax3w/zLqm8Kv63ZTS
	CvsorWFdMbDFWRMSHFAZbzy/1aMOGTZSnA0Ttk2/6oAfMPH/dbaB++khAch0ag8R2u+EYQI30Dp
	78UEIF2xsvIE3ugkVTHqGc5sA02zVhRrjMghqwmuvcgCzlYWUcxID90uodNkO0UCVe/R8SJzVwD
	aQt/Fuk+4+RLj347fTMT2W2nMBP9251L8nPjS+PahCZWfyTqsOK4IhNxjXR9ZXRBpxomBm2O/Dn
	pXFv7e1eyBh5bNZcyHqTpHc1fnAhkyDxoefIEhO1ts2ZKDQgbG2SuVuWVcd6SBRz6m6wrFma6V9
	Z8sKdvktpJ/W6mxOzm1LfcXi0tF4+l9gdwXL0BKcjhI9HOzcAJj/xlAP2c3dNYg==
X-Received: by 2002:a05:690e:14c4:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-67f6ec87cdbmr5157581d50.63.1796734987941;
        Tue, 08 Dec 2026 05:03:07 -0800 (PST)
X-Received: by 2002:a05:690e:14c4:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-67f6ec87cdbmr5157569d50.63.1796734987403;
        Tue, 08 Dec 2026 05:03:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71498385e9.13.2026.12.08.05.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:03:06 -0800 (PST)
Date: Tue, 8 Dec 2026 15:03:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
Message-ID: <6bcxkdck7oqseeqlmoeu5kir33lfjxv4dwoq6nf5jotv4wxb3q@vphqzxrnvm2y>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX76qC7dhvvBh+
 Gngy9sdQ+ypyhgCb2GYn0HePUE9ZxGMpxgI8Uw0MV3zR+VnAgWu2b15zijyxo7NvsHJB5w4UH7I
 Px+OuBjVm6K4jS8kNzTsR/UX/BNw+0nKxbetpSpgoB1//OKugfpeX659gJxG1/uDxcxw9eM5k9k
 qDsOeb03TlMKNV16IPwsVwuF1fDBGBDvexUlX6skMvMcm38HbfzbYwzSiTaTk7pf/jneW02KKr/
 MXk24ABwNL2I7OLoYC155T2X9oSYfGO3gBYIKJQr+Rz/3NApiXrnxJTo860zhlY1Aq7/wadxQUZ
 rjvKTVJs/9oUwTfttUwDl0SHAqQ0EoKTrwPj9JoNYTV6uV/Ejxmv5OmX2QYHcuvUmWTzK5lfVRj
 6gFl6iyqoyDKTUrVtWEra9fZpTIaUqqFPa3yjecIN2o8xSRir9b4aT619N1xFASXKoU3KyvdGRM
 RGSAK21udAFzXOZdpxA==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b18000c cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXwJnyVAVaDkpn
 1qVm+71WVzmD0wrOzT9m2MkXJD8OxP8v4p410/LiCea4yEIgv5OOnUMSgCaKTUglQ0rxn0nHGUT
 LHmEz0a/nmZMwmuxr8JJdRz34fq868g=
X-Proofpoint-ORIG-GUID: 7ghsAGi-XV_htNPgs-I3C_QwfQVfnG74
X-Proofpoint-GUID: 7ghsAGi-XV_htNPgs-I3C_QwfQVfnG74
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-12-08 12:50:29, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
