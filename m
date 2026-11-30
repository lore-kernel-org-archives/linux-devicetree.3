Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073833;
	b=ga1JrcMe3wHmI0cFIpVS53EsnWqUJrTilnl5TA5DjAZuenmdsx7JwqN7yTr6v0iz8yQR
	 d++OT9QsQqPepyZVEL1hLCBtV4xIQgKtoGYa7lqct//S8Sd/MEV+QnfALX+3/E4lYq7gI
	 8InLFKUR8zLxeNQdt9zBDo7XOYwv5UIkkGdJSa79VpTfvjUAClXLr24SnlIjH1vKnkKI9
	 /XH0uuqPvG41rA+YefJlq8Rl3jzi654vJvdy2/+KVYiaRazVT6Qqz+F3TV90/nsNhil6x
	 DlD6ZhShu+hje7Ub2yftyojsBBdG3hdDa3+Hu5jlCQ884Jiye7DxERmWUhDGKlhhg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
	b=mua828/xtw4eox6okOxejdNxnk8HZcxD0s7HTmxlPqWpgnVNXpnfQlFOprlwqkMxIjaT
	 u+n/6z70noOx0HNocgPQoR03orUF76U4b3adfzWDmBcaYpwM4Am+VU00rX+7bTH0cYWBO
	 e3cMwde5HabLL/VAM9kotNvf7cMx1ED2vkTPFD5UfCM2/Fe9YoMCWYUjvlJb5r05zjN8j
	 D+BXLiR0XdjbGgv4/eQkzrl9oTKd7JpkGs3/Hjy1/zEvzfLjKSb4ClRTaHsAuHmX4VLSb
	 Nkb9CizyjwLt/NE1hzetEUVwWW3CVPu0H0/Hx4BKTypQWdx8q0lsNSYfexmQiQMZWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0+LgJfZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D1F60A263C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D1F60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0+LgJfZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwWcH3812119
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=95xF7iVDzzy
	Yqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=; b=Mq+YuFdRcTJThzUpn83/8y1IwEd
	cG8tQFoDl9xxi2mbvngen9Hh6Ma2FNeyC8MYA+PRf20urzzaxX16YT2FMu2/NM+4
	JDWwwtPV64am2DgRLYdzAkXE22zWEPk7GDPKkz0P0QuIysfBDncwiC/jcSNb4/cl
	KlOIad898lOikdPy+2pElpKBUdW4tCxBrNmMwxX1Xet91fE9AQ4uh8VOECcerNXL
	vgAfjf2OJCEHH7735hawZ8yhGcfGHwc5mAHu8Vmp5Os9vavua0rcELSV1F4i6/cB
	lIQS7TMKnTsXV+cFb/BLvzDW6ocdMn7vkdqgqiVQDhT94HQjd+tFlxYYDjw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso1186848585a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073831; x=1796678631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
        b=e0+LgJfZ5lnkBBrspnc01MsRJYdoTIuONHjPhr0zId9oTwmhWaM5J4buRLU7eFWqOC
         eWs7oJn+pggmRcNHretqv4EFEztxT4aIpsOe462v3TDqdSqCod41st6mGMB0R42Criy9
         shAvFkqc3gndHZyNFAIg4vAhs8rytQvHi1qn9xSldIhPEzmocVRp7jkBCN/pCg9eqMTv
         +4dm9VmE/3tMfNxpEpV3f2ZuqH00BmBQr8/Mmzh63BynImC48Vo9b4IfMrfw82hOeWb7
         xYnMpB6+PMP//XVPgDc+U0fsMMFhvtWE50h/rvXuuD4SIe5dzcjVYNb+68myqyDefsoJ
         PIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073831; x=1796678631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
        b=wZkINbekOnJzBHhrcSuHck/sZ7evkljxJZ0dbPUS0ygbPaxlrXYWAEAFWqis7NYs5K
         hx2SLT39zH+usPhbmmrZ7hBx7G4np1keinkXNSAG210v4YhQlgOu/7cXkGl9Ftz8vrK1
         Qhs4rXOYWHext5pj3EqZcYpCiRceAPwL49MDoi++WchtZJZt6Iz9446yaxOvdWabDJta
         rKRXzstMfriYr2EbhnOASUwMpJDBcVfcsg6+oJs8xgr8IOZk+9yWfK047DYPcb2ZaVnD
         xIX7bpY/4/MDBM6NTtBFQKdoStnjBf3oZPBGURPn/smi54N81kWvYjKjiNJjlLhT6uNx
         Iikw==
X-Forwarded-Encrypted: i=1; AL+hErG/4rHhwjJnligIjQ+apZfaPrztu+YqLbohaPp3e8PiNAmXDRmDw1kDR6+ID6yGcxVfdcmSFJz86sP5@vger.kernel.org
X-Gm-Message-State: APuU4Z9tTyAvRkS1bmPsUBu1PFynYCu50TGDvTzlYRQrKOzwo59Q2TJA
	gAUW2zmAZH+rj9qJKsWZapYdIthNv7R8By/Z3fMyoh2LvM1qhVAx5rj9wKfZLUXpkRISNtEgGlI
	jMaPTmyuri7GGzueBUOyllcrbEm6cQWXwwmAcZDqH5n4gv/lCrQgsYioPWdXID4ot
X-Gm-Gg: AZFdTZeTgZv4aYnw81d6a4xMBPdqi8Bj2PXbKaCMUD1Mkh35zMW2abbPLi+mpNYw5x5
	mxqPncQ4VaOkZUqSdenwtAnf8imLLVPu8CRIdu4d0K/Oh3suzGOXI3/8uZS2cc1YPOuS9DUo2uh
	Sf5haY4WW/6unvyRSW5x+ua/NyJF/V5N074gMaR4Y6mSBKpfplTtQjf6SFKjutw6/N8LprWL0w/
	QGviVkAG3ABB8BiSisnsD7oZG1G6SWRJWvbcaaANnJshT6s63ZNbcUjz6COAgp3rYoB9G/TtMNJ
	wCJ2jNEiffmv7rzvY3PQ9yGObERVsyGbC6QdJfvkQcodQNYhqdy7csqfCc0R9/Oc20VVo1aRud0
	9fkpSKRnoFJNlPVZhMQ4w09cKBY2Kk/sXUQ5z1cFFhSbMT74ih0iCi+pm16RMPgDJ
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id af79cd13be357-949bab27025mr6581544585a.69.1796073831095;
        Mon, 30 Nov 2026 13:23:51 -0800 (PST)
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id af79cd13be357-949bab27025mr6581538885a.69.1796073830631;
        Mon, 30 Nov 2026 13:23:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:57 +0000
Message-ID: <20261130212258.7376-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de968 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1k75r5DIkDDs
 dbSbebFiVar3lvW7frVSkwCK2l+ZyW98UHDutLJS6/VnZvRo5plUT04o2WvTNLBaP0jUYSv+fGW
 UjlCMmZpHs9RKvAff0DqkH/ElHd65Zw=
X-Proofpoint-GUID: xKIKi2SOYpMSHvdZx60rcZ9GwTexq2HQ
X-Proofpoint-ORIG-GUID: xKIKi2SOYpMSHvdZx60rcZ9GwTexq2HQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2dyNnfxqfEbO
 ZGu0cpCq5BdTFUYbCbOH7E59DCEzMyCvMbjvNns8h2ujRFiRCAiLmbKfTiDVmIEQSFYUs1Wd0nn
 EF3u25wpoe+fDSMEaQRsUo7OrgVRV3bJ4c7e5wHP+6IJwzIJxrUwwsk2m80SyNQWXsFo0+PPYbx
 aiCXhdG/QWKsugpb4shUoTRAU6FjmE9leSL5lpZ3P2NsiNe06sVZc/qXF/83xdm/MB4ul/XMZrb
 WGD7+1b+uh27x1xIzBCzOwsv+empkTuPLZgms9k26iBencYVPOZmpeclv9lL3OONU27MatjN4T6
 173pXbJ24OGXugNRzVPHSw4zzKEf1Vjpaff4Silx7Jh4kfgM2WTMeQyx70TzPxlCV3eaIo+8Ejd
 HH1lYpzghRIPGyefvSDdsYmKCQrSCQuZqc7TqoM8n0uXGtyrSPpta3yTeIjSmHNxBb/WPAmvsqw
 OmT+SXYmOYwJW5S0aHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 34ec5a52aa02..627c665eef43 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -267,8 +267,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -775,7 +778,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -787,7 +790,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

