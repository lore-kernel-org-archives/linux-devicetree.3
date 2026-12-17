Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514550;
	b=J3kEquWxDPGZgLW+CRoKuOeNJup4TApLvGz//n28rULg60JOJcS/BwTmH3BPqnUojX9d
	 xTj1wQLU0wH2j+uHVYX1zYJJ892nB75CH4eEegZmWQHfWNTNEDXXWGl9aJlhXMdGn+3GF
	 Pxl+n5bGdgwiES2cBTDiD3ZRTjF/rOxNXARhBlP/cHPI73LOu76hd8p9OdctznJCCY79s
	 I4sBGdGcpe4dnql28c9BRSXVIEl7xTqoDVngvEkn6b8Jhbf3glHqiYwBYP1w8NidRZRq6
	 ct8Td+tL5z2va2/8MI7uIhZH9n+SrzVnhiizrBR1gg/pAPyeQT92Bi1reV61+7hlMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=1ZBKFY2vq5wEP2ajWJ+7WZIlnkhryfOJnTlof6S/1vMxxNTiu4TPM1M1q7kFCrdXm67v
	 jLjHna1SibfY1EfZHkYn6j9QOWBaW40oD+rEApmqtGc6h3GvruzdPP/Jw+Yo4a8bt9sj5
	 NR2dGySV9yiH5CvJ0/Q8QlLYG9VYdSzfreUGztqCHlughwUizbBfHZfbPngqjCDYY/jbv
	 6xAgmF4gWIpn+2VoQq+ufFL3p0vBPRrSvyycMvXprQ2oFV+uTwjRROO+Q9ClOOruLjgxM
	 8G7J7IXUr1CoLiTDh3EXI00yXa8iYzcUMfrRIXQypvbMSvT6JcCq/OKxHOmSDTGIDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0F5606A33E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0F5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQOx51322410
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=mFGNzFFlkLz5Fupv
	JGYyXhNzRANyXAQFs6diYNggtwyl+A8cHjmJ+FGQk/Prxw8ka/mJZdKmPkDSaoaI
	yPhLrhoqy7XwU909H6ebTv3djK6fBLpf7gREMP1N7uEvUVbQZ+vdD9KDqzj10f+I
	Ag2M93OLLpKM2Yj+idQ+9igm4XXGTN/dg2GCTtHTIiCSOhPgry2VsSma4+JHmIZ/
	NamGfV+LSLndnWSmU4rh9aFv9zdyRNHDbEfh6lv0UgdC4Vr74gymuAEfnZQ76sCb
	jrf46x8zbg32c60xbcrEyLVpFsephOQtqJ9N+rX7BvdQ7vvuXrvxXDdV/cVzCMnI
	A5AEDg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegx2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c9f66cb38so158989385a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514549; x=1798119349; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=Hq80Z4zI6NCeeSjaojwDCVsU4Luo+k0cosNKvboz850ZzgozQbhFIQw/uh8RA5E+m3
         ppiZ7h8UIN6/n+vq2Ldx+FbsuygkXTY5mTo9UAtej4Xex6N9Y2RWbXkM4ilyYrtSyQdQ
         SA9rP4mO3c25dWEXhysYnHjwGetkm6KfMM2ZuytweWMjIT83TQQn8Z6ovsij2+XXT3rh
         GB5j2iDM9hhXyD2+6LHWeSB0ZH+8VIfLloBPM47VT6fqa2ARS6Ew8SRXdMXvHTp2GF4E
         e4U7zmzdpg8mfOpHQAIS7bCiWTkTMlKkq5HWzqSS3bzT5VFcooVjfytcB5sacb+AhuPL
         p08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514549; x=1798119349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=de9bNngGHO4douQlNtXDHyxj8880aKcf43SdA4mia/NxCqiuRDtKBEsW4JUuZD/sPj
         7ALOV44PpJC6CIzYvIxuqMzxTGVcZVmeu90hu66cUAYGEX79RZvhug0rEcIHzQJg5LED
         09j8HpRoyAsdJRw8t7W9FjaynVK62jGncbEGPbwvO/GEBuTxkPxMlkbo1wchhlKta63n
         EB8k1Ql+B0K5q/1xmvWav9tru/ddQjw7iSo+hX3yTFkiz/EA/truT42rMi+VMJdnsKwN
         h9FghTogRtyYW8QOoDJXUi8j6HN7Fmw1/wsTHqYx7kZVUV8XGZ6sEXOSGFSthutrGulY
         Ulbg==
X-Forwarded-Encrypted: i=1; AL+hErGS2gt7BRAsXBAQdllUByDbvcanq5RiErfbydN+U3xf7TbPcAMe+SnFxrVYJ3yr/1eha3YEo+3ioFBs@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ4j8h7jAugh56juuojfhD4h6YldEGr3YUc7mFOmnqr2hjxjCC
	sLVf5jpOsYKWiWJOumf9DSY0pvYThEVBgCdkHr+rAt5MOuQEopQ81BREzXszN0DCqjlkMW1Gef7
	qou3NomcyuqNG0zRFSohzVR6Bk+VXcHcNXxyYieuIpV3vhoe6yImvgGTfioDC5Vrr
X-Gm-Gg: AZFdTZd3GOO6zj4BBr3YSthGynYB5D2IMXKj5bvDalbkc84UwCw4YzrMhOBM16QnPaS
	oy/N6tYtt6mZkoWwCghfyYu2Eky7IZ6h/vygUH5HXQgNv2mS4KXDBnQ3ahYvFbFfiMbPFCGNp5M
	r+zjkPaeLw4FyyOgytPCDs7FSJaIujoT31vNQ3Q4zSbXwiI3l8aN3ZPcgKhO5Q/TLilp5YDSbhK
	eIRjmNqFdaWgkhptVmeWzzC1+A9PHRO+i+f5rER7rglGyMKLU6tpj0UBFgusibFG/5wowoVxSP5
	px4tq/oiDT7syI/l5RDxuj9oaZg9UCCQAjkV+6fxDi21g4SxzHfzV8cCu3ykOXSkPWZKx3RqQw2
	G0pUz6T5o5vePPUqq9h9ISQhXMGlRjLqfBvlB8qUlVKU/6nJOjFAUxedOt/uvwxX6HF/PnpmdxC
	e7GVs2B7v4j4VfH8I/q8VbFPGA3Ba+/xIpLUPRivcm+ufyEq/twl2BbkB39QwN0uxi/D3aDgqb
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570614585a.33.1797514548790;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570608685a.33.1797514548195;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:22 +0200
Subject: [PATCH 1/7] media: dt-bindings: qcom,msm8996-venus: allow an OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-1-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UtrfSKhMEUsyv4BufdCRP1pqtR0JnVHl3mY
 JiDdFkcgt+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLQAKCRCLPIo+Aiko
 1SZyCACp52BAF961Ey/RSkTlvq+MrZAL6V77ojwb3MpvQN8/vnicp+DTwdQTScxnjvG1nY7rDKK
 8WEDOx4kIYSN0W6Lww1LjQyJxLZ16sdCxRZsVduinJ40fhUqFKqjzlOFq136bv49w50wmn/ZBXM
 Giep4UQUIAKY7ijIsZxRIE5pvk3a0+ZSUpR8FL8wcyAOzi5xK4YRy9qVrT/d2oDK6gVpeOyqXwx
 rnFNy/duOVycrVLrVxGbL/Ymao6wbxObknW8jtI8O3VB2o4iGdyo6+kT1YuJR5zQpabRuMsUnfZ
 Hq+Fvz0mLHuoBk//eVjHboeLw/xvWB837oDxfoETJ6Vh7/cC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3HTKoWivNvbT
 VwTucASbaY3mdHW29mm72BdxRfNViZZA3M3ydckgnZXSF6PjTgEDN0kxSfuNWhkzf4G2Zty8qe6
 7NvfK4DQSDxjsSAzrMLc1SvbKWHA0JI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXzmjnt1IcDE9L
 LfEIY5PNDlITLP6zGh6SfnKD1Yg2JaTKoO+ngCdef4Uwc0eWXFdiuiBCmrKX5t4/I/unBBcW/f/
 aaQ8B0CNsBfLWVdh7PxMUZyDMR7bLCKkS+ashxKkcmdP2AecXHKCcsL6aud742KgPEccevhJWbv
 ctO0A7q6AbaZ6IV942xKXFEQ8E1+bW/pDS4rUyp84Sck2X60+wdL1FlqLHeYf5DjYkApALQ8iFl
 opWUwUbqKbM0jmkplfJn6E4ztvU7GC/c36D5e4H0x11D1nFY0/CvQ4xeYyfp788o4misWA1JmkA
 SshRAm0sv6mwVMW6jsHwAxhFa7i0F5Bo2dF+ps5J+o4JWTZatvQ0NPE+3IqlkuRWjBXXjSTSDy3
 XfTR6goVJket/4z1owltKUAC1JWKatRYKw/nzZB4rQQ60GHjLV4mU6R/2nPVveUveF09Gr0MCvh
 /W+0GnI1HNt+ArM9HWQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23e535 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Nq87_B9uPwizdhFgK6OsaxON-vKNiP_W
X-Proofpoint-ORIG-GUID: Nq87_B9uPwizdhFgK6OsaxON-vKNiP_W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

