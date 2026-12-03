Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288667;
	b=Y9UH0SDLANttvrd3GtWc28r1MBKSy5KgT5PLv6FjqMi1oL0pddpGhp9iXAF5DsihLUaY
	 Y3WpfXjYhjoZmAtOYCLLnk9cAJqyWBBI8ghydEFmnnaD5GJccm+fHjeyaf0xoeYaTnYiq
	 Nr8RMYfCPCLQnhdJhQXPXfoS96lwSwhIWiT7xq8Zh9tzoeDUCNA1nNvGTMHqXIRwc5dyZ
	 xtz+0j3I7zpY29UrdZzAtCK6vACV7+cPmpy8Jtp0hhGhj15Usu2x0iUB3nsvafdAKj3zi
	 e279xq4liuD3420nmCGF1o4Z8yPC/8xv2BBC3wATaDm1nHR1rpcEsP9a7AGiigEPoZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
	b=lzwDUqJm++XT3I4tLDBG3YTyQajWeJeh7dMkkTrnXYVM0/TEYUXVzbJwMdbfnNq8BEn1
	 /5EEWLL1ZrdgUqrkpxwp3tpI6mKAJujM629kQ1gGvfJzqL44yp3pceeM1jWn0KpshVZMg
	 5VW81eTzrLMkYa11tP+UsFPsBd4GYWgXN9TWIf7rKdjFrR6P6eXfuzo2wx9CKHFoYKNLr
	 OgPTNh894KQNa+vSH3JHyciiYKaCyGTcOerJEPJORLDNSlo1b6zfn5bwZiO6uo9xn0Ldg
	 1Dyz0KRy4lF0nsYjpuhDnaHEuzSycUqhhkl2zQptr5c3Gi1toOj7BUzb1iT9KKveFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzFPekYU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BCXGmfM/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCA7606A334
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCA7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzFPekYU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCXGmfM/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jvxu4058562
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 09:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=; b=bzFPekYUGDFho0a6
	GVjUfuwJJTo/Zs6pI/WKYSpV5bexeobYcp5wV9vnWjv+L0F4bvLZC9sTKQQAd6ON
	GD4NVeT40Q+ws/GI2bL/29Y41vE6zH4/CTVHM3/zCSHWTTkytEpuWthk6mZ+nwx+
	HJW85Y2+tXjSxKnQ1bvTQxm3+DjGmemXoLK4oAeSt7PYmhiw7VZVlMSJHe0lc5XS
	JdP6GwgGq5d6q2QwYMgrphvmBNlXU+xHe0YHPlD88lyAbs4LPS00oWTDRLU365bQ
	IFKLyzEcGrGC5Yki2O2oByQIntRamj3vWlilFRVwbi2we/nOURytqbEUrnuvyVWl
	KSWmAA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgqyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:04:26 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92111028a03so244139686d6.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288665; x=1796893465; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
        b=BCXGmfM/WohiI+QLqNgBoL/FZu6QLGmiJfThAG6z4Az7jiIcEoZ+NMzSZcNVc3GaJZ
         9vemnUkChqqe2N1hQv6fEsQTQQ9G8ERJUl6YQTbYJcDdNigsFuUUYzlJ6XX6L8etzO2/
         9Wj98y4Rsjc8Ysfye/W8mJbInLU+KeOp9mCDAfGcyzoFHfDe1FCuszLsXRXlv1RXV/uJ
         Sj2vGAYcr+NPBNTSEqWj6XWlnREZ6ueOJiCdBBZCAfe7I2rf98MYh9a9uDP6askoQyTr
         BrRwoQtzHP1yDKSU+pcwzx1IOn3+X0ijsk6quShU2WoeSJH1rThO2b3Za43bzipn8Y2H
         SVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288665; x=1796893465;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
        b=cIqRRXcBnMU9gLstILXa+AuE4qQUFlOFbNyvXgYHK024//+zfXeD9KpbypbWpDp2Sx
         6vUjWVus2NSMy4sPC8Rum1YroGWBXijo773DMb1AEydgnjvWF++jx2693JNL8R8vi7bW
         +mAvrmQ4pziOaNVp/l2AcQZRq8bUgvrMUnpTnY/ot+1IsK9/vFTw1FMXqVoOoOQaFEoS
         omDylpItGIcxLBPrMOdRVR6Lg7KbEAQAjAQsn7tmy6I2M/c3T6aBsM0+NCe3m+w46ukR
         cMe4v0P1lEbuWCKidnLDZx4TKYWOU295jAPDSp/8TNmMaTd5B0E3PfjG4zJF/m4S1GGE
         swgw==
X-Forwarded-Encrypted: i=1; AL+hErHwo1/kWkbpwKTc6cg9zlSRn4x9KRGLQXg+RHj2QOuCUEl9GrOBvH9k9RNBO+CQeZ+RcIduz1rBcFDx@vger.kernel.org
X-Gm-Message-State: APuU4Z8IZFG5xIxZVuw+wkT9Z3FMulHPnhcXxL2M7qJhiKaEts4POHJ1
	wzkD5HdhKhUh9Uqod+rusLzMNmlwHF51WxHwNMxoEEQlfeWhiCQIYZgYVojzqXgS06+X4dKrEVq
	qTMxydU3msmciTxbgY8ZmiNQaYsNvUZyOVj9an2Tc+OVUxjguG4SI2Z00xFW2TH/j
X-Gm-Gg: AZFdTZeEQ93wSqaeT0cYWMk4FlJxYIauRZmlS3MMJC7eKXBpdvdrZaChad6NakXgWbZ
	UYxvc0gAQ0KnqwsfW73uLe/kS7cJ2524OWYhnXW43xbILNhuVzZiVuagJLXFLdryMWtMNctZj1E
	Gc5GkzzJDIu/6upop2Sh4fnPDn09MucogdgQ4wnP/sKgl9D1SICzsI/Uzb13UNVLP8kDMPzrc0Z
	NiP9wffF9COxXdnHGXOkJtX2B319TUP2iAGoUrZSo0k6gzEvkAQGpn2+cAVyZ66p1MJeFNnNYlx
	ALxanUsB053/8CkexGIUW5Acz2cgWyxcj1iy+LJ/an1GmVYsiRFbMiQZ6wk8ytGEA0qwx0WYDQa
	Qhr8g9ihzoBzxdgEFoGW1/N0fXye4v7pM0RzjtQ0yV7VgCUzT238lNolQPO2R0npK68M1RCViq3
	U/uU7GHe/vm1k/3RzVjYmEOPxB1du7Uvzo/FmJeOroeA==
X-Received: by 2002:a05:620a:f04:b0:939:6de6:9518 with SMTP id af79cd13be357-949ba9dcc43mr8163495285a.47.1796288665348;
        Thu, 03 Dec 2026 01:04:25 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:939:6de6:9518 with SMTP id af79cd13be357-949ba9dcc43mr8163353185a.47.1796288647682;
        Thu, 03 Dec 2026 01:04:07 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:36 +0800
Subject: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path dependency
 for TITAN_TOP_GDSC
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
Message-Id: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1349;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fBX0BVvUrTuQB5+wGVCoYOn8ovz/Wko/EuYXZhVuvTE=;
 b=k/42xavLKgkMx91Pu25imaF+AvOlodGaRcGrv5BX1ZVNpH3Lrz5FMEVHPVYzTjdRrg+gC4BAU
 QWWELczAvp0CFpjRIsap4s5/L2/NOeY8cgX1F5oUciVyA1LzIgGgCEB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX2X2joRJqoX6E
 DVo54NB3vE4mQBagSlP/b65f+XjI/jIhq8keZj01sVOI5KkJ9egBQuJarFobm7iJRDTEVhnCKmz
 roPduLU6ut25MmzSQ+WWiP8t+R+LYyewaZ9qiOGd0rHwN8hc6gDxpwYM7pk0B3LktIAXw6rjCW6
 NJrJSUFAF1QZinz/vpsqHNZ1/+45JjoP/OsEDR/ABY0mH1i0WxNuhu2bXW+QV2HpiJw/XQwJAQB
 +gLmtc5sbuFPOi7SilorPwtgbif14/fTKxTlj+P9C++Vm07WCzXAq3ZQ7qWKTn9Bp0Sj4kj0jrm
 W2BuB7qZHd+mMFQnRs9Qt8zr8CAibr4iRXYQJ1hZ8OXA8oZqiZvAlaZ6sgJ4CoERH6+Uv/l5HCA
 lY2oKBsqyue+9E8T1YBLH/2zSgrCMK3w9/aM/jxcE+uRx9N5ZXgEfk/uIr5JyDayzAZvy8z+skY
 4DIa9anlC0xFtwi48Gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX9YYV/yOfJPsP
 yb/YME+UPZQieklN2dEy4pia2HJSv8zWIxFEpoNN4D03FCyxeu6xMuLyOd5zH8Sh7/tLA1jzjrp
 f3EhmLUXico1MwCQACOMDMZnblCKFYE=
X-Proofpoint-GUID: gc4xc8Z9bdu7FZprveeXG9UBbnS9HIaV
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11309a cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=schgL9W0h6o9fvJNLFgA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: gc4xc8Z9bdu7FZprveeXG9UBbnS9HIaV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
without any client vote while TITAN_TOP is still on, MMNOC attempts a
power collapse while camnoc may still be active (QACTIVE high). The
power collapse then gets stuck, and so does the MMNOC BCM, so any later
bandwidth request through it times out in RPMh:

  Error sending AMC RPMH requests (-110)

Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
voted for as long as the GDSC is on.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-eliza.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-eliza.c b/drivers/clk/qcom/camcc-eliza.c
index 7348f4dde65aeacc27182a926a8c0e5b88eacd74..389fb580985ea8b667ab8cc41c6675c0d9057a42 100644
--- a/drivers/clk/qcom/camcc-eliza.c
+++ b/drivers/clk/qcom/camcc-eliza.c
@@ -27,6 +27,10 @@ enum {
 	DT_AHB_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2526,6 +2530,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.34.1

