Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073806;
	b=nVuu57YnXMmfPu0fGQZGx7Hf5Mn7/yW4Yz7XK4hAPSREOVWUFyDwdqflcw26Gu2LEgSO
	 jrdCbGrVBf8nMIkFKx0KqerW9vgScLLR+aIqWjxp8ssNtvRXe/Egr5eTF0cHc0R5EMs6D
	 ZRtu1Oc04t5G96t7Pd5Kg+UKRK+GIhrvi5aAVb9Eg8nmVBVHLMloCcUQiaYeF/8X6ifMm
	 8ciIaJHkldZaic+e0a9QmEEYWZuXbavTEGPCytSJTXXryQIprvqar+I824OI/Z3GQmydO
	 Rix1RCsAAcu863Z2/9fWMpESsYSRldNJF8kq72cAwXs6Zw+Q9IBzsudntKvt/zk+cdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
	b=XEB6BOvc7coCnKpYN2dmJqLo5L1RjMjC9Cw/B2LCpk5FRI2+OCu8gF0lFX5BynY73xVO
	 34VVW6B/1cqU38qhQtloPkJlG71JclOKpoJj9T5UmRcDRKlQTKibd0xJQKQSq12E5wX7z
	 xtc4+LcgsAosSPH3vZ/0sPiorAQMQ0fY/fwOEefi1ecRhSA9nuKb6UNlLE4CkKQKCwGBo
	 XEFSijehYyRlhYgMixnTIOko4lY6mq5UVbwYxWrKh0SlBNaQfkOWeB6jdjjwJyO4Y3U7A
	 2+8mmqtbvqiOUvJhSi5F0to6Wdz1L/Nr9geZznzp+Xy4072wDP22Lcp0h9bSRiLf3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="awZfuDr/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GixKeDAu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B50D606A69C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B50D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=awZfuDr/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GixKeDAu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQJUJ486805
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sHkeIm4RalR
	pZ4n87opkytrHR25vWnrE4cHamlKiGxU=; b=awZfuDr/l6rhnL/HiqbnshdxaTR
	5xJTUuSbZqDubEKkbxuq1CPwmgIa4ustiwKFquPZuIVDYYkK+FJ5C9XhKzQNBVvY
	hHH0sf00uLC1U9BE9bRw+QcbF7uEBP0CT3EoHRRG47k5tth/2q3dhuCbhaMuDUXW
	6hDNYADxadcHCd/r9s8DilB1vaL22QBCXGsjBBWwiUiCSa/TVjJb/V8YoCfV5TgN
	a4STzB3VACHkrRHtFwcoYB3L80hLfKBBoCILVnpgbtmItF3Mwh8lRgGtIhbl7z0I
	XBswv3KSCVrlVl0KjJbxA6eSMfYL6pKqY1hYmKDRAnpQr4Z33rsJ/1T26kA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjf3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so1775219685a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073804; x=1796678604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=GixKeDAuWjrTCevzGi+IQgjAbpR/fGdYmektoIlKP1qf54+fJiCDBfgMpKo9MRwC++
         TG8nOi52sKUHA/bCenkHUDcLdVJGT3XgwFGGijGPVCbXuKh2CvEsOoeqEyQMiL2DVfYz
         gPxUEQwOvVfODHSAVHxpRs/c90w48egdVuLPWUqiwl3k/15kmXLdMf2dS8meEA1beKX+
         cOOGPCAD5QKqYJOvdq0toS4vIna7TCZ7PLJuP9QzWvumpDZoKnwlr1Zllvt/s0jdyQ43
         Xi6WkEUqgWX2z3mkV9iE/9UGHOiZz/7iRaQQUg+PXFK019d7V6kYCnOIgSg7CmT2RsKh
         K27w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073804; x=1796678604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=nFncJlnJ0p6toHMQ5c+1F2ER+XZLa1zG3LoijpJUFDO1CnBLOqWHg3SsXHgfq5igRI
         DCZxZT4XLsV3VFhJPlfzJcmnFh8XS9dFio+HPxaPNPDk2hFZnbjfRnaLIapA2CeAqNAW
         MHvenUFmKr6/kDeBO5xRdMIsjZChBRJgLO8IcEluhOMGDnWzWlHH9Cxwo4kzk7M6jQ3f
         GvykG58uxfKFH17I3rAVIy+JDj1BG6ySgy60N44MAW7FXdrLu3P2s0HZnxN9cC/T19FX
         1xXjRcIUMLoUnSxnDp3buK1P1yMTdBKYWK+XYL0130duPgSv7XCYkD5X1fomhY5Gf7hj
         OYXw==
X-Forwarded-Encrypted: i=1; AL+hErGiA0sLEs0o/ZkKXGYlGKYl8WkGxQS9MTazRDxqvhPhiZZXP5vP365u5mWRJqnZgViaK5ekUzO75S8d@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q0qvS+HZLj5PpKEUn5iFyRtaWpRP5ZO0DCxKb7n9+aCrCdOKT
	8X/asbqJqU+kgkhpaO/B+vy37GguD3d59p2x1WYDHZ+TwcLNK3cw2QO0pADiHFOqdkJCYsYByZq
	BzceksZtb79ZDzKqTqC/pV3qNHlMVXoVD+v+YGYOnNVO+XwV7l5r8B1T6/jB+9Di/
X-Gm-Gg: AZFdTZd7cPEmKbbbmrHZt5hMTnPC4WSV6uP1ndx1dID9+WU1YshBkQAfPuqiUM02ZU9
	BtyPqOekPGJGP1Vm810UsP4q1MNh+zWBe9jX9mz7JA/bxT90hX+5QQHQctckjuxPQ8P1Iy8bdGE
	/TPEdR3u7jVumf28FDKboq6cBrx+TXnuS3XpvTU8Ist72/oZFNcy7iMF49BGBBdztvLKrVylvM4
	GUMUeKQh2FapNanx7NKZESmMX4greEA3e6OW8HFGID3cILJDJjJSsx/Fi7IwdLptnqGkfItHIHE
	mYTdxFlArD/x33KLRcK/DakzLBZjGIOefHFjDUdrDqjh7WS/q5P1j+uKEZDfmg+pLgnfftmdAJc
	4n/w8pu0TimIP5ESdOYN8yn5xhE+K0+EYVO/0w1hYKh6lSEheaDhtpZNzfasEEcba
X-Received: by 2002:a05:620a:4610:b0:949:6b5e:33ee with SMTP id af79cd13be357-949b360efedmr6898419585a.31.1796073804343;
        Mon, 30 Nov 2026 13:23:24 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:949:6b5e:33ee with SMTP id af79cd13be357-949b360efedmr6898414285a.31.1796073803866;
        Mon, 30 Nov 2026 13:23:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:22 -0800 (PST)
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
        kernel test robot <lkp@intel.com>
Subject: [PATCH v3 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Mon, 30 Nov 2026 21:22:42 +0000
Message-ID: <20261130212258.7376-9-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7SheKon1H5Ev
 vDXWF2Wmi3ysbOFNyD6t25glEMtnjlkJI7qTMj/kdGbdpTBDKQVqTiu4S3pmYZ9gqvAceDjnHfg
 LURqQtm0/flRmwKtkzOHClYeMoJ9j9D1dMPCkae01OrDg5VJt1c9r5ze/bk7pEW4A9PFfdOSXVS
 JuuWU4rzYmjckOUgaIEe5npVlWjUs5Vn3UoJXOuEiqMEXJH/HkXW9pkcqjCqqOWlwwV4tpY1hC/
 1wLo9nKv2QseTjzqB4qTe2FsxWADhIagY34lixDb+FiP1k3QCMRfIrpbzxdWz5Eb8DZon7aC847
 sj+QliivQjEObtqQtpTOpCewHo80IEr7MOQFYdKtmjtS8G+taH11uNIumfaJ3Zyvttvp7040iFo
 XyLXG8EM9CHEL1iUnUbwzah41Q/8qhmmocPNNoZlHTxIut82rNW5P8eHZfI6gTEJVeAm8LzfO3r
 gphRKq2xGf74DV4LpxQ==
X-Proofpoint-ORIG-GUID: RsqNtfzvnOkX95ai_kuFphpAUg_38unG
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0de94d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/auwGdtW2Aww
 kIG45CC+chDlsT0c+y9uYZ1ew3baL2L84QWCUwYUAk2EpyM+r/xi0CqmYmTS4Jj07qXe4P0xYWl
 g8hJdOfoBPp5ln4o1M3OJxFthSHRBJU=
X-Proofpoint-GUID: RsqNtfzvnOkX95ai_kuFphpAUg_38unG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Speaker protection pairs each speaker's calibrated resistance with the
amplifier die temperature (T0) at the time, but an in-kernel user has
no way to read that temperature.

Register a tripless thermal zone over the existing temperature read,
named "wsa-<bus id>-<unique id>" so a user holding the codec's device
can find it with thermal_zone_get_zone_by_name(). Until the codec is
initialised, and while the PA is on with nothing cached yet, return
-EAGAIN to hwmon and no valid temperature to the thermal zone, instead
of a plausible looking zero. -EAGAIN would make the thermal core re-read
the zone every 250 ms and keep the codec awake.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261124071812.oiRgQnHg-lkp@intel.com/
---
 sound/soc/codecs/wsa884x.c | 70 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 91aa004d7137..d0a00aced220 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -23,6 +23,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
+#include <linux/thermal.h>
 #include <sound/soc-dapm.h>
 #include <sound/soc.h>
 #include <sound/tlv.h>
@@ -1935,8 +1936,10 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
-		 * off. Report last cached data.
+		 * off. Report last cached data if we have one, -EAGAIN otherwise.
 		 */
+		if (!wsa884x->temperature)
+			return -EAGAIN;
 		*temp = wsa884x->temperature * 1000;
 		return 0;
 	}
@@ -2058,6 +2061,42 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
+	ret = wsa884x_get_temp(wsa884x, &mdeg);
+	if (ret == -EAGAIN) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+	if (ret)
+		return ret;
+
+	*temp_mdeg = (int)mdeg;
+	return 0;
+}
+
+static struct thermal_zone_device_ops wsa884x_tz_ops = {
+	.get_temp = wsa884x_tz_get_temp,
+};
+
+static void wsa884x_tz_unregister(void *data)
+{
+	thermal_zone_device_unregister(data);
+}
+
 static void wsa884x_reset_powerdown(void *data)
 {
 	struct wsa884x_priv *wsa884x = data;
@@ -2194,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		char tz_name[THERMAL_NAME_LENGTH];
+		struct thermal_zone_device *tz;
+
+		/*
+		 * Register after runtime PM is enabled, as the zone is read
+		 * right away. dev_name() is too long for a zone name.
+		 */
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  pdev->bus->id, pdev->id.unique_id);
+		tz = thermal_tripless_zone_device_register(tz_name,
+							   wsa884x,
+							   &wsa884x_tz_ops,
+							   NULL);
+		if (IS_ERR(tz)) {
+			dev_warn(dev,
+				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
+				 tz_name, PTR_ERR(tz));
+		} else {
+			ret = devm_add_action_or_reset(dev,
+						       wsa884x_tz_unregister,
+						       tz);
+			if (ret)
+				return ret;
+
+			thermal_zone_device_enable(tz);
+		}
+	}
+
 	return devm_snd_soc_register_component(dev,
 					       &wsa884x_component_drv,
 					       wsa884x_dais,
-- 
2.53.0

