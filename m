Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962359;
	b=MHXppS4CmppQ/YGuEEpn696sPH7Xg5K6zmTTc0zaHlIi7yJnZ7F1/kyt7YuEHlHAv3UL
	 5ruexPZLtM3a5dvIvHRGxmkeNiVDy9hkX49INXL+vsWQkIakob0+gVpOcd3I4HbI58JVK
	 7l86BLtEDva2C2QtfPZlZCzRx7qQ/m3BquHQhADL2ggRKsQ7AqJl51n+2oLNgyoO+sgi6
	 BSEeYhSLnj2YBceIsXtYN9ZbCCnj8zcmN0lcQ/mc1z756uyLpuHZ5RgwopHhrpi+eUu9l
	 kcSVyWfoarkMxQNslHdz+blhfrrHB7+wykn271+3tTz9ClwVRviVoDIjDUfoNRWklVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=0mcjYhX/CthKc1MSadXvdbfBcejjnh/A48rD3NuB0Z9h6oHLjvrfO9NB2DeeaSa4WMJB
	 SfCvVZjbUS346iiKCvYGSyjGquE7SeZvGFmer4viCJpPixJkSpvi4xpT5m6V1X6mXYGrX
	 v+LHWV+lg75jMAmC/L8RI8fDb5SktcJcJenIm5WHbj/i9Jh928p7v2u9yrLPET5Ay8HfZ
	 9PRLKOJhULV7nBh50GwSsvdEMDdrFvBcMlfMC9yNmAiFcoZfus3Dw2tF0Jx7xeDWrk5V4
	 LiQa+gMZvRNYqDrIjWcqiofi57XjPY8diYPYCYMJb6C4I0XgNlMR6nCLAAfIbDD/WTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H6LH/WPU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wm32doKw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B22606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B22606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6LH/WPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wm32doKw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2woZO110214
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=H6LH/WPUCi1Nn/LzanTDK7d5oB/
	i/Xo/+V5wqRFO0MKUvW+k/WzVepxfoZbytbhC9FVOyMf04kkU6LjUI+CwQ2utUJR
	E8/UOu7/8322av4J/H7QNRaUQ/gYG6ql0EolJYGatx6r74SS972LfhvMnKlwl/uD
	NFEn8OGVwVvbFKHs6v33TcpVWwPXtSI17cjH0zu/SRowyMivaUB9ZI4PemMACz5l
	x+IlUYFr8U255MIr+myoehOOeNZNrddNaNge4og2tC8OIqbaujp2NkcAyp3A15Or
	GQvuHmmAfqOlMTEuQY6mEHORg8CrRVqFtmyP+zMCtPb3wqvg6Fsa3S0G3qg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp8pxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:12:37 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so290106c88.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796962356; x=1797567156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=Wm32doKwYjaIvKA6AUpdgu6eCp8Y2M+6KXbdlpSzQFA1wO4l/8qLG6ipOAPw53fP5D
         c9b5IkMfQ1+IlpeKfs9QyBFGhqYW4wzF6smLBBayGNVie2O6jK28SZENs38LkWLfiGpU
         hF0Epw5EWJ3mSE+c9EeUPBSfHNL8QLRVAW18fbhn1r+GhhaZ3Cbeokd0AWArRade8qUU
         lf1Ph39A2LltjcMfxGPHpB4N1bgC/BdkVCi9wlxcHSNggCewybqY4eAPpIqFNxNf0rcP
         NBHQlo0u/wLTsz8BbXXsr9CSRHKRp/A9qeVOeexwp7bOgOn6eaqS1Ke1oNMF7ApZrLfv
         u9/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962356; x=1797567156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=a6d89YdIqpK56Db5W0tPIiOTmDhzDw8ekbhBfmHiKE6tchS3EnBs19lh1kHf9znrKn
         WAnNUDsF8+GmDWn+42Ha2xVqgTmPnw9pRTqh1wG3icDgJN1xvs6rF4mfCTaFTB+sPGQj
         D5FsNfMO2WxcwSzTraLgs6VRmLCMMnC/DtUfx+4I91yREEwEXjQ6jvqmnB0kfhWKGU40
         VOSEn8MQffdpW2NGjm11RQigXuT1xf2ZEEfGJhZFFcEtgtAcMQwO07p6EDmpjhW3pi/0
         4EmV79yAKTcjYtyd65l3mqCGXoVUw6yj1+Qxwj8MtXhLt6CpFaWgwYZj8qHPeG/7f7Q8
         R4Yw==
X-Forwarded-Encrypted: i=1; AL+hErGMzzCEmWCK3z0nbqAJM7m44D2XcMcoi1basyR3RkiCPnGfpt6pyVWjoUdWSUrsdUWUYtHthnXuja4+@vger.kernel.org
X-Gm-Message-State: APuU4Z+Oy9csy+K03hp1ts/zt74L1+6OIKGRpXZ1CybJJ1vHqK94MWvd
	g4+Nu9UiFAaoH2d23xLxdwAsxCq5CeCwxXqlyHyjUzoSsJuZQOd2tATE+z1xGqOUgS5RrkrfE07
	DS1MNXQXninlvCmmP2/fsaP+DYn4f9ZcgnBqUSNBJgf0+sqliMHN5FbgelSWyhaR2
X-Gm-Gg: AZFdTZegFgsrvH891/ZhWYN2gDgFKxoFwRQk+GkWC1p5dQobf6lia6qXwHZaDRCtlQI
	YbXKJZUFRIk12RMMgs5+/Mi2SJ4NWXDdjX81xQQktyB5ELJLZXYtPtcgNQDT/cWIDpvdcN069P0
	wt0hoNa/67Pxpp4db9dJI78eS1fkHIDiqGrOvOuaZMQS5rm37ftOqxiHSMCf1lNbpyXFlbvP8kn
	wMWOvbZJXatU76ELx76VoRnKR8B6wsVLhOoD2xfKxDww9tw73zJ8ssZaR0NO2hUxFMMg4mPfbwT
	NnjBuDkADabO/Th6Ps7zLdn4l0eqlCPGvjiNJEhcjCSGpbSnkdAKQMN7QaFDic31QovgTyKSOIL
	Mjzr8LumLtdJcfDe7KS2HqBYDUODZEA1+TWJIE1O9F6TujF0JvlKYEfhb1RlQ6vsyXAYyLxruxp
	mwfmwvTLe3Kb8FBVyf9WFE5tNmFe8jnLaa8Oqa9F85xGs=
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr1275018c88.10.1796962356441;
        Thu, 10 Dec 2026 20:12:36 -0800 (PST)
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr1274995c88.10.1796962355849;
        Thu, 10 Dec 2026 20:12:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c54848sm1273485c88.15.2026.12.10.20.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:12:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Fri, 11 Dec 2026 12:12:01 +0800
Message-ID: <20261211041204.948381-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfXzesdnk+qfA0f
 RUwLHwq7YjXqhl3PwNpUtrzRn59fICt2w/1u9xNqcEPT4T4ZyMkzn7PTs5LS/hoYS+8Pxkielv2
 4XojNgoBAE3zQjDtB/pbDIkC6Ob8lfM=
X-Proofpoint-GUID: LZFsC06rrLqhV9sVp7D4s5oMcw_aB5P5
X-Proofpoint-ORIG-GUID: LZFsC06rrLqhV9sVp7D4s5oMcw_aB5P5
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b7835 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX+DASQl8HOHOZ
 Rvfehk8IdheEBCi/Fv96N8dw/2Ucg3K+tGM1pU4tP87Oz5Ok4pFgW+YLISmqZhdPn4a71ZessRA
 fv1KE294p7MeMwuWJbr0fFaui11caOCP2WAiTsB+ox1sttCc3rfdXSVzLhYA0fPT1pRQHxIdCNL
 yXbyLsq1X9JqkNxQkuZIzxQMTNS9RYq2u6K0cZBYTo8ZC1myf5jYtbI3W4Xgz9PJsJF2wLvCFsK
 STzuiqivTdMsWEfweOfXC9T1SiHwZo8WML+z7zY5gI93U1VJhxNAoCnZvd9Po0ZR5O1M98/tpAp
 xVRO5LW361t4JUdHiQ9DrH4Px2w0vgOomSNmsf1wcD8fUqdzoqIgdjr48nnBOS3mjf8HkbbuK4m
 bhFOY7FiM7bfY0llh8bqAln2Fd6ox/RWU+98a/dZoau9a8kvOU5C1u0zIeLgOxEs6Z6uHjLrLPk
 zNmVP43ecwEQJq92LYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110016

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

