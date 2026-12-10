Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874900;
	b=0shF1c1ayaPNqTOZPSYup0tZHGQdtgdS3zJuxrKFjxPjkJRZYy1SqWkQOfZ1BgJuiBvY
	 OKHT54XdauITrt1Egq3tzgPP0orBOzk8nzxABLDwoXHvF6Ia9pSCGLnyHlsBRV6BxIU/i
	 2zlshYlMQSA3NF3BCapuG9hBaaprWVY4Ld47cFoJ187Il/DJrmtojc+JjxzKsOdGRYrSu
	 t4lXKTFuIg/SfZHAwV3JslqiOAjMLcuF84ppsi1m0XP+y2o6mh8XD67mSV2Fy+wbpsNAe
	 JDkzQlbVQA6CXSdmxC+PjcsWRL7it0zO2e7zzPsH7ypQbQFy+HOhAYX00yTGNH/Hk8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=gDgY89X+UwNkhNDlZ/Oil/rgfKCMg2MsmgDq11yFeZQjwDH04/gwJ2lSuDJBAi99kVY3
	 SO21qJpKufjNneUcmz9WGRulWieFFJND6GcEIg4vLP0U0RqK2sYeMlx1jiULPTXpyRPW0
	 C4AAsVJPW18KnoRmHBr1mksTTU49PILgYuhCIa1QhoAr+K2nIiiJw7wh6vuDBYU9XaEJ+
	 qpb9cFoj2wRO+ZOOPZDnko1pK/8ahwHDea7X7GiZZPypACuF2pVd8wRG/NX2M1EnLLGFR
	 vg1nXG9HPzAlkeTseBXLpvfh/cwXVVf+P6eFINxWIS0A7Io26rlpFA4KFH3F+ej2Bgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lH1mO6uM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrRW20z5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACCC606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lH1mO6uM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrRW20z5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LtJ7L2095824
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:54:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=lH1mO6uM6N5MYBj/zxSuGr7h467
	Nop+n4w5Ws61EYgokyhq10iyqFGPvim+uQKrNlbNULkwboyZooLKEusJOcCAXc+H
	PZbWPVzogdfTSUut2SbF+sPmkiPEucP8nbhoRfippmg5LPQjtJWZrJ7RPSB5cTcn
	uZxKUuJZ6/UafOcidvzzd7yEHZ7uKu/sH2LpLHiiW+26ll/khJ79G8j/o2TCTqGo
	nUSYDDadEtMFj194IkXY8NmQDZn92mbS2+WzAbhcSs+oWNvvyv3TNHN5RENoF2yQ
	5rgdqwlyfYKK0d7Wwqe6Mv1wqP/lKTSxwMqvvNseFOBw8QLJQi0BtI2dsog==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muk0jr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:54:58 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1518719c88.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874898; x=1797479698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=RrRW20z5PKZ1bnYLd90QBfjsOFbA4Epf6H5WL6eUYj+2242vKerJzVduvbPUyt/gdt
         imtXOBZg24wA6E1zEKNgbOd22s89BT1Ws6hVBRWMM+z+AwH46m1s6KmW4HUAu8MLsV0r
         xRbfS91wghHHhCeirPSOkAlLsn0PLNidLY5uRUy1MJiORWhLpjznbvlNmaZFgqGCyfpm
         5GenBdDLrgiTUpzVfcKXhqoOjE0cA+EPkzqEsXn+Pf/ihFd1fB3OP69E6I3YbCs7aGUY
         0aDPkk+gY/hWGWYCIIH4OlXFd6j76tqGvxdr6rdiOR1WOlvWw8QdmmaTumD0wcD/KBYt
         DqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874898; x=1797479698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=wk561PnxWj4MEncw0x615KtDK15eHETiPUUPqa/ER4t+iH7NipRgVXJblQpgq5LRPu
         E3Sz6rwvQwvxzTjQAuouaSBoyW0baNK4JgtHPMAmliCBAG3AMPJ02ZTm9mOKrBi3zvXv
         KUuNR74PngjiySVtu+jn64oy1FIaF+LJDKdl8X96MIgD2mrFs2qqcLJgscOotf6fua3u
         AE57lcbky5E1jkO7evJ7jon8lZtgKR9GiqVV9WooaMeWGSJiw9sSTVV74xpxY1tz/k+z
         Maw89GCthhqrAsJ8iDnBR0j3DGlpvl6W8D6bYFC0f4fWYsQrpGWj9LxXJk/Gx9PzQOJD
         UHgg==
X-Forwarded-Encrypted: i=1; AL+hErHt2nCUdyI5Xu9694irlPlmAz0IJQ8o2PhVOK/jzrEKA9GWMefjWWzhn1iKXxG7Zl1ZXjmeIvl5/cV0@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q5rPLNaoYSBVwIZs3LacVcS56TIOQbbehaKNZhpp4kryWQAHQ
	dKsADTSuLsFJ8cnZHn9tEvyUjrkl/DjJT1cAV0EMWdoZ816lpPutBdVLVdV03wraUVv3VpvUX2Y
	s4pEcjtL0SgP56rPDp80vQFRMbC3phbCU1dAsVmZyP/5pM9PUjQsGqu7S9q2hCXFK
X-Gm-Gg: AZFdTZdC0SyKa0tHQ0plC6LYPm49vDLlEtOEEUMp026+N/r2UBL7iUG/j7OrjVtCmwT
	F7GQUgafFNgSSkU2bj4MoSF9/nL+WyMNoyC1Ud2bDSA2KFHitIwJyOuB6lH85DiHDyQ6/d30VNK
	fQ4y2ayJgGV4WO3/GHzdSFlsNjuOn/bN2Vcpu8KdJ5ZoU0I8/NmOGJgHJFHY42gofMQ1+6v/j1t
	aRh8iwxijonZQbxi7f6gGjShTUM4LvMkRHZnafHfDzZlLvoaPCXXuoJ332nDFIiKAXYUCL4S/SD
	qpmdMyEN/ugKkKLuj/IjdMCedEDB/2B705IM10qw0cNrm+mF8Y90puT60UcPj01EZwWXYtZF/fV
	wWmrfbx2fVJlp9By24otvbpnsuQRC7Bfyjg/wLTUmh4/ESohk7dDjEFZQCjlYApMJZ5oK8XuTLS
	YdpmeEb/4OjH5b5YnR2VWzylEBkv0bVbgQ
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr4004283c88.4.1796874898049;
        Wed, 09 Dec 2026 19:54:58 -0800 (PST)
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr4004257c88.4.1796874897501;
        Wed, 09 Dec 2026 19:54:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm16557461c88.10.2026.12.09.19.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:54:57 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v6 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Thu, 10 Dec 2026 11:54:38 +0800
Message-ID: <20261210035442.762233-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a2292 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: 4DGS_-ktnskoVEa9JxrAWN4PSpoFdPvo
X-Proofpoint-ORIG-GUID: 4DGS_-ktnskoVEa9JxrAWN4PSpoFdPvo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfXwW7rLzWmojfa
 VmhbOG0DgmXr4EmpIG/8NZECYjK2aIOyXE3s30Y/pS4sIYLJnh9MoBmpnOcQYBRtbL/nzCXsvMp
 GXkmhYoA3HtVKb2gobz92r0+42OLTng=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX53WVLe7p7Ba0
 PPjKcfVCVfGPie0YUagklkLWCTE00pTRYHu6lX7OfhXU5kmTMiWfJ3SvMUOMyw4dWZQl+Ue01ky
 j4wmJbVZPySTfWr/gmeSan/TrRgj/F6auSmvfhYupto3yn7Qdjm/5HxBz3ZjV0FoDhlljt433EJ
 TXKSBIgkktl87fC+EaQCBcnPHolPd6m4Ya2fmaI+hT91YhomnhrP+j33DzVbZs836038MyQuSVH
 4gaVAjgmfh6/SEQY1HJBkJdE2jGEqkM+7/znTgpuiZM1zXXdjliWJ+PnV6ZFMOp32rvpZfXYfzQ
 IeXKa+jGvNTZD//6h/XLKmZhCtJO0n1KGy0JP8WjQAZy1NFbdMqdjL2r6ioIT5QaCZkvO/ZkLhR
 6aOArQOgT6Jg9oDHKTW9nz1IHzQ/+XBBfP4avMEbO0R8V6eqFSDYJAIlCVof3d6vN6ORMd/Apz2
 5hIuIhL/wCwThqHiSIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100015

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

