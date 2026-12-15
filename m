Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341681;
	b=a5P0lv9G8cdaw1RN2iTlYi+oQZApCUh/m32jW0sAWbGPCD4w1ObOSMVnOnl35XBwMbkr
	 vzn8GC8XMH0uX2oFquTxbErA1LAeKhfC4NuK++5WSkxYrGwuWkcAIKc6ArZNcp4V9IVeu
	 klmV3fJ31TKyuLAeRF9jcimVuxcUJ3Ni0+OP3g/9RLoyWw1jhfEnVTx8p9FVSoybxRsL2
	 Da4afUA3KOgbhaJs4G/92EXDkkj15CXeHvT9Dux70i8FAvZGrhs1vdMvnQSPimnMjLUIv
	 y/sPVZ2LOvfGiruc5PYc7u1E0zGs0lPhCV9+hUxLiCAxwLlmJ2JmG6Cnkk/upxkf1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
	b=wSYEWIpIw+ktV8sX8Y1w5A9vEtajzr3nC0iWcLvZK/fHYLpT9/kfkA2NfafBEhUML2RQ
	 xwbomI7ESOtI0gz7YbAz3+f0T2LEbbkiNkctHb/EX+c2Rz+IUbYoj71fE1AuJGeZdoDFh
	 WMToXu6DCR/PQvnxQB6xwmWiBJKcf3mrxq3q+JqPVXRqeUseQ2Z1O27TLYteQGi1VT0Gb
	 tgtDF6jMzxoEj199Zbl5qeEXdD8Z05EYtjVNLL6BGCTd9jDxC9kp+4yhvZUAtCwyufxex
	 lk0kL1BmfrBQbcCFbIjyR5fjbpeCt98xbH5JLm29l51ItimSmuDChDqw1/8bKiVUApg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2C7606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2c4c2052243
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=; b=Xi9vAsMgnq56dJJ3
	1tUmY0Pj79gcJPUFCyu4reeXcgOPYaOId5OCrUbYFuW4uqm8Yq+Ohq1p8OPTHt2Z
	+8WK0VmXPGKYeY5QhWUghNqJRRkm4zwFRbrTV/CJNdQOnMopLaKq5qYTxog+76uw
	qjZUtWNwfKN7JdZRBbCk07X+pTBjNyDJbAVbv4VCZpUJ7nRh8p0VyexkKhEiGgNH
	92itj6KY3RUzR3Zuone99mwQqupV49h14OLnPhmI+PVUVRtxtaPwF9GLD0liZLsr
	KhsKz+gS3OucJilP43a4/nVI0keftOpvbnjb+cKDA+KYRUaJtkLZ5Y42IBRQ3c1a
	J63JVg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu01t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1275672b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341679; x=1797946479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=VlRpKUm9j9J/pijF05euuQmV71MRyxKyvgqNuOZX5cKs3Nuz3HMvoXXbW7jc6wn8eg
         JWEE8z8Lqjdnty95ZBaNrYDs8s/jeFNaa0E/BrI0/K3n4+QNTpxLNh1oiwVxs5hV/Mka
         MZJUGMN+HL7w9fI+rGFN593699gz4tzawPViNYy626ZEbLYrttg9W4X5mCHc0d8RNlqc
         VDhHpXRf1XJGfuUyyJJYviG7d9N+lt3G+gPAQ9AuiV5AgAG0+XWC4hAMCh/AVLh/cos+
         4WXLy+bF6FqCrtXiD5GgeDUUASi6dVfW8ZbNFdobjM/Yxvx5hdFiwdns18cKmSWiNkbT
         FRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341679; x=1797946479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=m92x6weJOPkpzWk83jUfO9JQ+9JDpvfcWARfVn/osqhvRIpruljyHBUeMpV30j3y93
         N+njIcKPQ9nrXxNaZrIlDzrJCBnd06sY56f1UutuBU7Sz2GXhVzig2JSpr13x1Ld9TuS
         MsRPdks3z6JyzczOMQCEblSMRQOkn6uNu01r1bB+Vygf5NOqfuwp8EBW6KeMniePOgXX
         Mcf+ax9Ur1I3nFPMJGTOtR708IcY1eaVlrZruqxAa04y9SIeIl8pP1Yv+jMcld7d4YnD
         euxeOc+dd2sziQRbBdI1lmNjzfh1BXPxXBe1xikJw1TVgCGrt7FdA8kjr9kvNFKDhgsi
         PLrg==
X-Forwarded-Encrypted: i=1; AL+hErGXJx0LSuMfMoC6AxwkGLQwVuRDe3Ffoz+B4Ux/frdi0i4Z3mGS9EvAZRCrOyriHvUUFAmnNpaDv7OL@vger.kernel.org
X-Gm-Message-State: AB4q+uENC70VbhYbZO7XOpCSFhruSa9lCDvK/fY3HSnFDT1kzZs+5GfR
	X6YSBIqz1+LusGDn1vB8BhkSUEqwaagxuIDXakgxkRpmet/2/v1asdOJz9F9pWuWBIbntlzoss4
	YAodTcees5jl2+PZvr4j4BBTUfj3cY0khvPpQwnJ9rcFC4eqrAkGtf8nwSoDRCbIp
X-Gm-Gg: AZFdTZdd7xeOyIVYo9WJ2ANTFWWMxgwD98j+/vj9HZCylaIScLFKv30Ty90fVa7aVlw
	Kh4j8Wx5NjYFfnk4jw2VIliyOZEqYfy/p9hgRZq1jtmF8J2ga125J2/qwynQ2qbEuuu6B+I2XAl
	kk7WKeAJTdI7xcibB3oJ+/jEiapofOB/d3vFrQoyI5FSX7e8lpv0xMhs8ZO0A+w5xY9TchwIMP/
	QRhMtgSfU7fcOPzBEX90gZSbKgJqkrkR6P/jriZEzEfJ8+pAflvBMRsBXGfnx9NxBrWa48cDCI3
	ZmQkKd//cGjH6GuxBOZXf5tFjBmNb86buVGvmklC7tudyyoJdrA1bLMgYVakFir6zuzLn6LR9wd
	maBNrBoOCOBvpPL0XQtOXyDo8H+p8MssXKcs3yxaibItW5kZlAkzI2RI5HY47mSvisjq26dR9Mw
	==
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400640b3a.49.1797341679135;
        Tue, 15 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400616b3a.49.1797341678635;
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:39 +0530
Subject: [PATCH v2 14/17] arm64: dts: qcom: hawi-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-14-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=743;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tzh3D1027NZkp4yeoEafsHS+TOZ8hHGfKIK0HPuXWSg=;
 b=bNqK/NBjRRtY3EayWWOrINTPg0Y2UNKMq7H3hrqyI2auCXj2b2R4yEE7cSm7q815RdfuMFpFj
 fHMCsHV/NI4B1Qt52qlwDhsrKON1F2GHuIeGpai2MgwWxNFocw7UQO1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX0rN8sDhlUGpV
 FkBJcpRL+Bg1Gflijrp2Wi2eWdXjLDYxzY3cyw/J2+UnjbAHuYn2DrtiPG6qCS4A/S5GCyVamt+
 8a3odybpVT0kdmb6XHIZapybpBkqOPi3OQSJmCuUOR7cbtDXBaf5dpGulw6erLfjZuGkrYG41nM
 Zp9roUFnMMX6l6w8QZqTcYdY0rULJxHRhUjJAgAP5eNif/yCpgN946qSHv6+pyOSNCAB46BKdyS
 vsH0MPXtBve0GaeAdKFbkEUSOCPpND/vQ6AEiWRGwTm9Vb7QqQNl9Z2wdJ8Yq0FZp7I9fWEuc/X
 nR+XkJgM1QQlSvPWM1V5xsjI+wmMSbOvbmz2M4jrMXPxZpCAgMTawJBzldciH/BPCp06cR+axan
 yUmy8qSvCQOIMOmIZcMpNoh2o324AhM99VYsoFQt+HsFKxj80uKftagEd894nWOs6h2iLpQWIdh
 jYfSjWUBZC3OhG6Hpnw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2141f0 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=fF9zt-HNKniO5dK11HgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: fScmJQ0yo9RKq7unXRWgx4PD3ec6M38k
X-Proofpoint-GUID: fScmJQ0yo9RKq7unXRWgx4PD3ec6M38k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5At0rQf72z4x
 2g2JZXlbbH/JvzvLlZ1mBvJPwSeuHeU8pRnWjzVP8pRZ+stdWEcJw2w/PBzZhLw2+RQveZ4Z1rf
 YiFTlB5w1eTgbh3foegjSC2ySUW1ATU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Add the secure firmware name property and enable GPU support on
Hawi MTP device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..26559b1f03e1 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -780,6 +780,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/hawi/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

