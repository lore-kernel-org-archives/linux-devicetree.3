Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215845;
	b=XbYuG98dg+jdHLemSOjBGr1ld9CNZHhBd79ozLaIWs+DgSmhU5CPw78hPf9p6xdNf7gT
	 wH6pMbhSwCIBjjK7JSaAfbouxGIOepWaq4FPrY1EVRVOlFZVLAxJHyMkWpW894oGPNnbW
	 PAbPNLti2Xae0jS50nfjupnEilu4bRBuOO2LX7x4c5Pe9SISdzAy20Tg7rCylJXLZqgl8
	 Hvbm/LcEyBmixXk8yCzcmx4IV1oY7pdUWp9bUqczs+my0BI7QaCzPhSTP/ka686Tw/MPi
	 aVpQbGY1+MiqYy9rIuXyMPI8XAkpJcEH/sNNEVtK/otwtXNpXI0MbfVclZAU1qU8yBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
	b=2EoP1PlErACLiSsCqq5ogu4UJLEscvpCFnZu5aHNnBE0mj6j4j+N89p5dizbc+D0g9RQ
	 lLQ9ya4bQBJOsbOOOmnP8z/IHfRAU6JzFYaORXGyjEN+8+WWBakGVaJrTe33U9kxg6OS2
	 IueKwwNToL8EqIild0261x7AsE0QbYSV5rlrFhd+JmLMKsMllUAfo3qVbBs9R7jiJGGfb
	 goAUP/3k2RSquPLX6n4mq4eDeDYsJ0kT2eBfgyGr+ow76BHR+tprYvCtifACbZk810f/l
	 Rc2Dsom/bOocLkOb0v4meR6TcnN8652gBbg9jhKmYgUMYcNi0OuABt9uWchYQyknDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YNz8/UXA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmBJ6qT8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5258606A32A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5258606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNz8/UXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmBJ6qT8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B58TO2144086
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:50:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3nhmQwU3iT8
	N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=; b=YNz8/UXAXW11ZgmVuyTnxAAriOR
	Z/eSkmotF+K9cXRTEqNUjyQlBFz38abSFdG0dEg4SRtJx9StA912XOpm1VsSZoil
	KEuIhNMst8j3sQ8wy/OsTITXm+E9CVdqyPJVy7vOG2oUOV5QVRmc0xnwbyDMim06
	as4824hDxcXlOQZNpIHupSLzkZo0k0bCaBTpxwYQb9TIgnSCKGhc6H+h9KwOd5sH
	jD4bN4PC6NGThtl0sxEGt2nZfdkBiuTLGSmx8YHB0bNx5R0RGspcSdXDbNTqV8KK
	bp/Vp+2LwmfzHjov0/VhfpMu6iDkiHJupfFUDEtMvc7VugJ4iB759hrrqeg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56gbxh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:50:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so10449306b3a.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215843; x=1796820643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
        b=GmBJ6qT8TH5rSiiDNWk2r7lfVwlPLiPSntIJUyRKomJ18gRByRJkqE+1xpN5TcKQRK
         6crC98iP46uIZtYgPU8LIfJajXgSMwDqV92Oa+fI3OgWtpJPbwmsJj7H5uW3eEF1lMgO
         ea+Xfv+eRbGKOWNe7sz28rPag1QjcWqgg3dGL9Qgs1cSWPQHxiH6sUeUCm9ZGrsdseOD
         4LfwX1teGb4C3r5fbrw36AX6o6XJeEtmNksvgryUG4Jc8pCD5GjIGuayXxJSH3NS9Gr6
         hJE4ECpdGHsTo+vyqpbBO4tVrZS3jimvvsJtVONqSeIZlbQAhOBIxesya6/DvSJztPLG
         S+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215843; x=1796820643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
        b=m8ROCrvYtIXwesGv2pSIlIYSTDT0XjCANccdbrpo80kMzIsnPEIbiw7XKY9EK23sLK
         FlpzZW+cmnemVV95i+T9yEaWB4ZbaKbEk5mf/EFS7zQjU8/SiszJHT2Dhh6rN3SFPLHF
         hCCBvXme6tGBzbYLAEPdvPTqWxjkUFzxLFp/Eti/+ps1xw4eDz1xQqz1trQJRsnlpfQE
         t3oma4ee4I7bdcLMuSreH9hzAm065rzwwf6O8m+zmTeywo9URnaFBT7zsalRbzy0M79m
         wNVoT540KSg7Q8jYuFQhpfmH5i8cwCqpLyYpslC52Ny00v/9TxxFh1EkGEvJzDSsqXL+
         ftXw==
X-Forwarded-Encrypted: i=1; AL+hErEOidQQ/WMdBQbuaatEPMbHRCQwCNa5/psvR8owH1/M2BXTmgkbVb7CiaoTgvPBUcjk05iW9co8TqXZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/qmqWUlstPUkHbUeYV99g6EhK8Y4JyLIbXqBkz1xsLz4S5rXTA
	LqDaYcQNsKy6u6ktoupRFO6dlriTFNQROJim1lgBUVDL/TcWuw2ncMvFje6QlDqij053Qy52DKZ
	4W+EyonAGFrRMueC4XqElSNAdNenuRLYghiAzPEBSGXgpxOl7ZnXS1k7FImcv0IG6
X-Gm-Gg: AZFdTZepYPnYwtA//T/W/piOr4QCOTeS5czxRMPy2QwJCMP5G3CdJpZTvpHqD6zz8RC
	MKA8yykZiBbMSuWvo10gMH3U0S9rZDyaQrOnBHkTu1xj9380NQB9r8Ti8yttNqaWOWy2qHVEEc4
	jtTFhgZpiftpmR2dvSpAObqTjkIogK+Ufl5XAhJVDmry0XP/+0PX07MO7QKWfd+CmmrUIrJsxxF
	wLQqqmVvNDYNDpR27nJOoX+o4cni837S++BZV+KdxvkMvxKZ7gTDxk+ABNfbtCWkrS+5IK2wtB6
	UXyIuJ55dF9Lxm3jRfd7Vl77TFwKyT90OAk1NQNAoWorsoB9hHkODPINmrXeYsTRJdR8f276fwT
	rZKmk/Pw/XI206ta/mbuTN0annqTwyLwfc+cq4zw2WlbvPZudD2/Sejia3cxH5ycGmchKXOa0kZ
	vI1Cz5PtJPKo7dVU1Y4aFimDNYy+awrpI8/KptPo3/j87K0sNgzerXW34=
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id d2e1a72fcca58-8c87d5169c8mr36884991b3a.47.1796215842680;
        Wed, 02 Dec 2026 04:50:42 -0800 (PST)
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id d2e1a72fcca58-8c87d5169c8mr36884961b3a.47.1796215842212;
        Wed, 02 Dec 2026 04:50:42 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:41 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 2/2] dt-bindings: mailbox: qcom,cpucp-mbox: Document Seca CPUCP mailbox
Date: Wed,  2 Dec 2026 18:20:30 +0530
Message-ID: <22cdc4bbc51d3d00d6b04c765a988a9d324801bc.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX0zOn+5J8JpZP
 6HS8n+cQ585z9PvDjQrttc12DEREhsNCKX3CSQrm4ti/1btjWJFEG8GA2uRspbKAv58tm87BKr0
 Y3w62XMMVcdDhxcIaf3dgeReqpxCN9WYjuipcLpgE2xRtCKoObe05chPxmjjytLciS1AKbE7PUT
 c1Qh/VIOntWwvGbYTVCn1cyD5lAgVRbvv30SoOHZQIcKFrvtQOF//6z6GjjRFQeLz+fVhqmBs9M
 yoor2vV+h1ZF9z4T4saEq0MteYHWMDGYxG47O/4VMNULAJmqD18qoIjMV7zwDl2aRohh3pdOqe2
 dpH5xxcnhYgigHgnVWVlvHmrczPBajjOTHq1sYs8JMa119ywS4FLDdHXLl3w62QFfdDAd6odoW8
 b8gEACHvX1zvQRTbf7qXh3vellrq9vjSVxrGYO1kiCVuAS7wsBxecetyQqAhLbR5vOFpZzzTkER
 cpPcbeGG2QvWrMfRrGQ==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b101423 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=eNB0ysC8f4Ey8ez0YwgA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: sMqVJILzsl-Q63f8ambKRBhyVyGn1Naa
X-Proofpoint-ORIG-GUID: sMqVJILzsl-Q63f8ambKRBhyVyGn1Naa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX9cMJnYvGL7UC
 lz8XZBYA7rRyebBTIM7Sx75wKGmHSUHDIn0P23zk4uMicPv8V9qxw6hJD4E6GrKi/YY6L+/8+Vo
 82eauIvPGTL05WeOAzgle5DL/p2esZY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Add qcom,seca-cpucp-mbox compatible for the CPUSS Control Processor
(CPUCP) mailbox on the Qualcomm Seca SoC. The Seca CPUCP mailbox is
programming compatible with the Nord one, including its channel count,
so describe it with qcom,nord-cpucp-mbox as its fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..4e0527203e5b 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: qcom,seca-cpucp-mbox
+          - const: qcom,nord-cpucp-mbox
       - items:
           - enum:
               - qcom,glymur-cpucp-mbox
-- 
2.43.0

