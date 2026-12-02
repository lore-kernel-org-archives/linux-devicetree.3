Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222553;
	b=5CM1sbahtbGcq0ueunyi1UBQZKUGbgbUVhiVZelIPXj9vzQIIo68BkHZi4E3o+SRZ0S1
	 cJG+wdqhrqJfHuZ0WGIYAPku3NYrAOLwjE1wvirJdCLC+NBFPQ2dxb0DOmZcRmch7yps3
	 JJn5BFm3MsunMhn4Gjl2ZSakZYGmQUHVM329fboWjDT3ZxLn2cwZf0veCtEmjgyPpVxcu
	 wjhMyjTJiq59O1WwCsw80t9uUfFxc/Df+OgJH+kVUT9kj+TpjL08J7wRJ0k7hAB5OgDbd
	 OuQe+JEMQldJZ9N0v0lkLfqSEsg7ZJV+T/lqz48eW2DnR2iJfkoRZoh7XTZFAqjlPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
	b=jTVWi9SSBLXILZgWkh6jDfI5uh7fMC21agRyywokivjD22PM4GOh50MHhy5krUtiQ+EE
	 8dDq6Ukqr35QXjOnOK+iG25dlg7Ik8HHqbK5YKGj+DGhB6Q9J9KlHfe52gxJCJ6Cm9Fpb
	 X/xh6sbP7SlZbC5fbyGxRJc/LzPdYo5qu22YG0g3jNn/wHAj2SMpUym3QyX+TzkhkMEe1
	 KLXNYJH6vu7ofryodaRWJfDDSKejVOjiT+CThM3Wy8xwPiTGqNWF6VA5FBgVSCK/MYdk8
	 wPcJjK3/qHRJGVSvUQU+HCsJjC2R9aFvKMsjk7Xa7ljo8LyZJsNIbJffLyTNDFlxOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B58VC6cb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WL/DoY0b";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61B5606A33E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61B5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B58VC6cb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WL/DoY0b
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQLPg1305198
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=; b=B58VC6cbIpK4G9Xu
	EoJkjBxcCbNMrmJlT3N69tE2Xtg6neQJB2ckr6hbw5zULsZYpd2aStlQx3M8Ge9Y
	cl1yBVxwGfj94n+cLA+0W9xTAP21BR9rYgg3IifaCBnCn6+nYCxlHRetrgmYkOCH
	58f4R0pawipR7DgjZCq24EpgLymC5ojNbHLS8pvp9/3HxblX2QxDmCUy9w/OdNTx
	sm+jO/zhwPIN77oJ1GkBl9cEt9Y3oQE2Y78aiW1xpV2fvThicbWAeOiLBSe3oG8E
	Aj3nS7xDPnD6lj3V5r/MwggfSJqsDMWQfiqzz8OUAASpUeJb9KMF4HWlueMJNZlu
	R6s/zA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430uug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:42:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso15428228eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222551; x=1796827351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
        b=WL/DoY0bXesDIS9MQYJb2nXQ2uRss58ok61MSd2uK9zexDPQS0nFfzbwHqhbfe8l3h
         NTAnhLAYKFl+CyPwWGSjjTj2N2NcL1plqWBbd3B84yPtCsyvRhJKCED6J2Of5/I8ko/m
         hTG3exZz7tF5qmqoPI96fQf/lA4SbZBY4MxRheptQM88cpUgq9RDexRUEfDPsA0INwfZ
         VnkMXK68/2Bv89OnA+eY7Wi/nPcoSlKDMwesPUzSnIZxmuiRoB4lPl3GPMJNSdkWlb4v
         ZoBiRIvyvuHH2pqvYLfeqOpt8qEkjHKxZH58rYXS6lfDX1WlRwp65Jj8uQ7kMMfwAeIV
         Isgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222551; x=1796827351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
        b=NUr00BZ4NkL0sm63n065fio1SLAIfG6P+3X+erIDa7H7NW8TZ88DfF0jAsZ28mM08G
         s3AMbEWkIcFnStlWnarCk8PpLugoSJbuyfrMdykdtxoEDkSJIxEsBewxY1YXsPl9GR3S
         Rr1ZoiPMNiA3hI1fMQSIx7FnD0KZnPaS5cI087LLapp5wMWx3Jsg0OMdeu8lFThR18nh
         8w7gNEA1U0M9k3lT85+u/8glQvdqImbsTWU6twsbtInxUhjp6pnuPapjrs91T4JrkpnP
         a8Wjux2AwMd31rcVHTpOVo82zu4cc7C0rCg0ChpOUN1aFIyz1wUcn07BwpYHAORJ/RUg
         3s/g==
X-Forwarded-Encrypted: i=1; AL+hErHfs9mEFmK6g4/jWSlEBX+iKEcPksEjZSStZoMo8CwBRbB+PAzucWgsj60kDg8n2rzCCHXqP4t1206l@vger.kernel.org
X-Gm-Message-State: APuU4Z9c1Kv2uvuOref4YAC8NPqDKTjSfrBaRcR56Vr6xmIIZ9VcINB3
	+2h0G/cBib5eurRQ4VODa5MnsogBIFaYwFBzytcanyI3bYniacqMT/gtCqnJNsZk4KEWYjQk+Vs
	oLG3WxDh630vBUPY+3fnkXaGV5mm20VPsLnnjoyj6L2n06hiuez/hOD7LIIIoUlm1
X-Gm-Gg: AZFdTZck2VBubBvTBAE/9b/OZ5xaBb8YRZVhwC/0r2Y9iHR/4U+2WYKLQmCXSr/ydMv
	GwNxeSAKrvYrpVINsAyEbKdzxZNh2EkCj8Q/tXWGCkMcaUJ7Gv2HCuIEvxPWu6Xo9mk8gIEmTdJ
	9SXDuX7c500SXv1KmwHunMfudadZ4iwsF7zN1h0zATBwcmjgIhlce5HyPMzj6LHP9PDIC757kkT
	+g6qem9J3Q1dIA1ua9mQF1MhlOWkI8hj1fUCM0MPfNoMhSzykRR1MZ2WpDrHTZUSNXvP3wwglET
	YAVDFJerxPFYtKOjQMRk4y5hHLCcDuHv8NEPlANGL0ZyvFnY4z4Fg9DeJMlEHMeXbn+Ug5w9GCR
	7/KelXcCbVWfmWzUTjhtdygU3e7TZBEKJRCU9Dyc672vc6qeSgVMlhZpGuWaxBpRqF18T3z57Ht
	QyR/UUW1kfXWDmRp6t6HaZM/cduXxCwprj68GAt6H07sBnOJFHowCLKh4iu8A=
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr28221641eec.40.1796222551096;
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr28221626eec.40.1796222550610;
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:24 -0800
Subject: [PATCH v26 3/4] arm64: dts: qcom: kaanapali: Add camera MCLK
 pinctrl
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
Message-Id: <20261202-kaanapali-camss-v26-3-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXwZVxCdgi0evc
 iUSooJrClRHToXXXyKPlXpBH1rQJxHl6uBFSmuGtshGoIL+vRkjKu/KeSXOlyusaOG48TKtvA0N
 XNmQVsAAfZU97xFf9h2uJEEsFe3f9fUYtrN3nHe7bFyiZYi53QHML9O3KpasL03bYil4iwv/fjX
 72SzmmkutciRysiz7CluqD4IZDCLxsfS7Vw0vzyt6VBzQckDpXadehDk447/YieISIahCED5NCV
 HjdN7s0edpZpxlPivABfdhY6LPw9D1wnPu+sjA+ss4nkMNEUcm1QFYpTuB8tvs5SNHsg4+Fs/T9
 ctj+aM0A+hvjoKMmfJBfhcJnDoihY0MKkSGCuIEmHReFJy+SO2uvg2M8qvvC6C0KCZ9yvN9TsaJ
 RHeBVRyJaJsgBh4+A9FsKUJT/QGVJFCVdek4ba86p3U5ObUulzR2Qo1vAV0oRFUL26SALJdqK1T
 dakl5ha7YbjHcSJqYjA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b102e58 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=4Dwyees-64n8yO_2jeYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX0+RSTt3o7AdR
 VBC2Pkzm35UjxnQpXWY0d1YaywAiCdJVPD4zsAeX/X+UOXqONNL4/6nT82kem9F6hKL0wga+DUC
 YGXvATlLIGHqejiwCqTdoK2DfVbMOhs=
X-Proofpoint-GUID: I2zubvlkJxM175qlXGAp3qa0diZxYIQR
X-Proofpoint-ORIG-GUID: I2zubvlkJxM175qlXGAp3qa0diZxYIQR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

Add TLMM pinctrl states for the camera master clock GPIOs on Kaanapali so
camera sensor nodes can select the proper MCLK pin functions when enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 382939c33915..a9f63bf6ce42 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4663,6 +4663,62 @@ tlmm: pinctrl@f100000 {
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_asc_mclk2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_asc_mclk4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk5_default: cam-mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk6_default: cam-mclk6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk7_default: cam-mclk7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_i2c0_default: cci0-i2c0-default-state {
 				scl-pins {
 					pins = "gpio110";

-- 
2.34.1

