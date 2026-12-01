Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129300;
	b=ckJwgCtRMvdUzJjsqu8JNTQvSuY2Kjmt+0CoZPr4VolaXLrLpT+gz0aycZEHD3Rk/U2g
	 VV7PwzMq4/CNB7uvCOsVoeoH0oRzvoPcgNUlsnvowUFpZ+YKnC7cpbg9ZkG5VmiFrP6Qe
	 2AJQkTtwMOlO2ChhCyipN/QGXK31P//9qhgULUljpTQddCMLPCaVr7EzRYg5QZqgGkXNb
	 JctAyJlWwvANQyZ6rfv97PvSAKJvLNmKSr1+WLJ7vHZ7FIdhGkmhD4HCt3FbV0nqCZUmG
	 49pSXCE+qch8T8ySmWyOXRCp4Z3gxHgp7/fDanCgAAoSFCa1gLMwaGTDofXtX6ktNmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
	b=icVkmDzPID/1X2bCYSSg2F+EWKgIlgznJCICV4AyO33VVYPd/2RHS0ytkRG1dmLJh0xM
	 d9mEJWby7tgSYBYc0nTxSic8/D8+6jQducMmgrZcBPKaughpjg1oplkkxeJYGEvHFtkM3
	 64zQnkVYux6EeYr3HHRwZDNVeFbPggxFd6EJ1YmLDd42asUfd30WyIHLpfL4VRcmeCU0Y
	 sCwGC76AasmrKcALBnqAHqLHbbYr4BfBVKscWML2Cr0Ht2FsX02nNeahntYfecayhfjyF
	 4Lli7ALDcb0M9xrndNZbf+zOGsPsGMDA1sDmFNxTQ1COvZIun84IhOZRd7Zi3tBLzQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djwr8Tos;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE91060A3804
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE91060A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djwr8Tos
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQOeF2313318
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sHkeIm4RalR
	pZ4n87opkytrHR25vWnrE4cHamlKiGxU=; b=AIQb9XkDL3zsxR41GwT5YNvP7fz
	7osopUy4+Qb8x/YVHPoPyvVLHPwFyeTgWxT/mCQzHhrGoKvJAAvEZxm5S3IcP+Sm
	7EU2fGj0Aif9Tflu2GIYMtACWOuB4mPekzc/HymVliEUkzuGeA5OZxHPGzH+Yv8t
	jUGqQ5gWnXmFlhcRaBV0SNu2km0rh8HU3UNhBJI1DubWHel4i0laut2m+ptMUPrK
	0Jr4s9hlF+zXdY8e4h/qoieG7wl6cKKja4MdBwTTcd5ViOguEvDc1/M/5wttzH83
	jGTHhJ+i18QUlEThGWFBYWqo554zpmbi5srG8kcbwTh3DUE0cxtekSi2H1Q==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213237a52eso183749766d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129298; x=1796734098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=djwr8TossqnI9ltMXfxhBNTuRBliy0OPmpdAYw7viGhYSX5AkBOh26jPrmzMFiwoZr
         gm3lrp5HpE82FtpECQwqEFksOMnyE3Gq1sdn9Tk4bx4h3MBKHjMXEinex45Yt9dzmPPT
         xn08BIUI7hL7FbnMx9bFMKDLMT3OsXWfXQs6LjzpgtW5bzsAFo+dCV97Vb4eDMWBjYS6
         04QjbAtKkr17gFQ+D17IqfZ7+6AehIqmJcv7mfGekBp/MpSEnCBJbrcLqjm6PMo7YHmr
         DwI85zm0IEqxofIP047/+QenF2Ipak7FKPNxk6IU0NBBaF/AMFtORU+y5UtbRF11W8Js
         bExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129298; x=1796734098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=O1lOLwY02epU3QFu1Noxjeg3fB8opGbEbyJGJv77KfX0z3Mpa3ByEg6jaj4SOyh5CV
         VqpOjFeIYxeiRX+WJqeKxG2D7mDCtc72ZIi4+H24Wt+WBsPUHngpJLC7jy5w/IIzKyDS
         pzY2micC3C5pbLila7um+S6ZBumlVSDcFu2m2FYN09zPTLqKs58gsGOzaQc62MhPQUMC
         xur1Tdar8DURLLS+kheFVkKNuO7MIRhBjbnsQHotflRPSVyQwm7SnPBFtjl3qA1PbUuU
         wKm4yGGdHdbPJcarX/1xQM08rkFrwn3TYY4rmfNZDTGuCo1VgLMPMsp0ohTTbH3Du2AN
         n6rA==
X-Forwarded-Encrypted: i=1; AL+hErE+Y01x045hM2ISPFlvNXfznt8LfghzpYd3+J2gdtHF36jz9q8CmKsGix3lZ1G3tYE2qIGV/xG4298F@vger.kernel.org
X-Gm-Message-State: APuU4Z/VymenixOsBUBQm1tVV49bV7CQ9Cqt4R7RpIr1XSoUfzl0p0u7
	4tjrln+3+rFB02XTd6P4g8TC62Nby45Z/peOsBrA2msJaP6CWXEOGIal3m8b6bvRMJKadqSfz+O
	RdIbqnwMYJBPXXGLFKVLmCU1s6i1ESG7KQiXWQNzVhC8LMefF2Vs8CZkYoWr3c/6u
X-Gm-Gg: AZFdTZfYoNG2zzO1XZKmHtHk9EbLBjxMLkcWJpwpZrQzivn2/wMgvTHwyIfuHn5BKXV
	oK/K9Fq0stmFDBxNV+l0TvfY7DGR6YXmS7Zqqn5M5qXfCx0SoUcXWavLuWGoiIZiYKYiVRF0jvS
	jt3jS/hj+IkHyRbsvj1IGsukokQf9Ux8G0V5SISoi43jaYa4Zz7cP5z66NsU6jurHEVVz0NT4eW
	/qYT6Vp7x99aWYwQvV96ihZBc020YVDF7uababyZp4nhf66KWwjrw4GVvYWm0HURjpFpsCSII/g
	FyPxDXVj4bX3Dr1sb2GZd+PO3kAobgxBeGJ8CKo5I/f20o6Intky5FmbPjRUMjABi0/OkLY8AqS
	1ZbfhkxIl+g2u/vAw4ZaA1L7CJer8WhgchS8ZwrjTX1g4mvmdNRBi5as45LnDUNbz
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id af79cd13be357-949bab1df30mr7453602685a.44.1796129298165;
        Tue, 01 Dec 2026 04:48:18 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id af79cd13be357-949bab1df30mr7453596285a.44.1796129297597;
        Tue, 01 Dec 2026 04:48:17 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v4 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Tue,  1 Dec 2026 12:47:37 +0000
Message-ID: <20261201124753.196748-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7b2kQAD+MhZC
 QMwcwUBxlmG3Ikj9sCHTS0ikEg6VF7W1MrXlx3LPZdHDvmhIwvYxHMH+NLDJ+0xroCjJ8Tu9rad
 dM6EiLj9oP6VJMNX8yMuPqz4FjXskZw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7+pctr+ZJt30
 PYRiQnfiBucoOXJGwDo76QDLz37yQeQe5968Fosg1NG+mL1P/8Br3OzkzK3YyP7wOvXoO2pZCnU
 0m9t2dLZcDzZfhRiIteL4PCDWb/Ib1vvdmMoGMTMFQOnTlzEpqg9S7iFFnur4u7S9caeGLP0CX0
 4LsAAYGD5iOeiak+GnLVNq+gLGgnhzKWDT0A4WcEfkdzw+Voc1g2/gy57R+RfUpT6CNlN/HLymi
 cfNgSFOhhE+fd5lyv7vvWiGfCWrdVu3LdE3dJfTugL/1uQXaypsDPxgNv9w1fcgNlzdgnHIZYCx
 omvgU0PFBNoImsMYWpNQOQlhNe+WSdzeyvehBH//rwKC8JMnJjfKnl5nRfwy928zgge/qxyZLeE
 tELpG3uaop62xOKmjUSEZqigm7P58EkPVzzXaovjx7PuuuP2a6JuFmj2zHak4VZl0SA9XsHLZVO
 aJ/yvy7Ls+sZcOny7Wg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec213 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: kV_m-MJhDB0iJWS23_VF_m-rOEPiyzf8
X-Proofpoint-GUID: kV_m-MJhDB0iJWS23_VF_m-rOEPiyzf8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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

