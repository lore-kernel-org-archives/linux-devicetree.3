Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539339;
	b=LsN+mpvHlNlCs72mrsWPSXKvL9NE+aG4n36owZeZR8iZ6RR3gdUa1mt3mbyMKf5jUuRW
	 3WBLIJIju9e5D0hBeJgd/N1O7D5rAPBOKQKZHz3oOpdJfQMBwm3yOPzjJwJ2tNSjFOTnG
	 GZqdHSPelcQElzHKU4jfrlrCWBHkQTD8wv6DR/QfvscyQhJXVrpMGdZ/6mDHTjNxbiT0r
	 dF3raJZjEXIUlicfHMGPwFST52pJ3CEtRormqBqMvxoMZEc9Xg6UEScX5MiHg82Cr3Wgh
	 7ZfDgHvbR/iN9cF3Angnzl7wJT/Y+qxJCtNIKFbYjdNkZfrktRezD6XPQVWWtRAMZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
	b=2NKGC0Pj2BLwCrw3GTXV00eoeshZjwXnEimc2Z4Jf2sy13Iy2QGrGfYBZ5du75GXmwAU
	 S12dLtIdQt5t4IoBsDgDLILzbXVeadC2a1eyBnjx3ahPonuhMNC5CJ0L5bLKGLpEIin3Z
	 WPksbtMpB1dLdKACS7VD3u8/1dL3okU0FtoBPiqFYHQ3B4EiuYIkEr7ff1iA13uFgSzCK
	 ZmZRAhrhbphJ7/GtdoPsb9GvXU0OBrNdXbfuMti4iiOo78uyP9TISzq2xZRVcLwir6JnQ
	 3y1O9oWKyFETq2iiMlfSCH7uY2XeDqnAfs5v2iLq/UTy7aKJ1e9S1KSANg3lmpG1iYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OSNCkChK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC1iazJ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA28606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA28606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OSNCkChK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC1iazJ+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kH0R3740880
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=; b=OSNCkChKMc6F/SeU
	1SPV+hcA6OzoHfMWAQta2sk+mWznoxcPicvS/zrBVm7bOEmfemQVQi4sdHJKID8S
	E2QOmaPQyJgwIgE0VKW4HupZhbdr013xkLs0TgWXyaCZquCukYtjR/4y1f/FeZpF
	TwIUZEvxDIZPkTceodmUy3egVSKiXRztSqQuP/s2tiqUddne8LOzWMO2nHaJoY6z
	2gAdxX1ruv+A2tqEJ58JniODc6fwoXn2QY2Rqy62UOj5JBk0Hp9m/DM0DaCN71i1
	H4YZ8gujiI86avHxjbnb5fdoxCmkzGiBYpy6JFJetfh0+g1jYn0tZQcF8K4CdjxL
	CRhSag==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3jeu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:15:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7720c6979so82729955ad.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539337; x=1799144137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
        b=HC1iazJ+lN2BrcDXsKHLvhvqMp0yPKByHOHb3rLYEyFh4mngj6Yy8jruGam9CR3GzS
         YyWzwC75kzoTbn4oQxW7gRAc1dAUJZKUENVhCYxtpfIfQqTR6nDRZtWoS4v5tF33eG54
         Vq+7zN9pzIwRW+yvDoadL5x2S+pNUBbToKckAauG2N4wem2pYWp3y0Kh6xpyHsoNgNzk
         0U6tFJWZRk+eATO6sL+yyETmFYzq7QMLVvmN/BFJ5APt14A8gSBX3o298B9Vr6W4Vn/W
         aMkNMe528AbPOQTuvhJ0oFSoGqBL/QFxKsfSOGXYAnJz8vMMzXxD3v0Ae4iYYcyqku0N
         fESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539337; x=1799144137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
        b=DiHVrggLNsC0tNjlq1DpweS+9R8OSMja/VAE6fwoQmpM+j2ALskuEntTSqhSpYKIqL
         Aj/eYzF6s6y288ttGExDWnnHvwG6J2FwRXrSOUE0cyQkRdQU7AAx7odNcHQis8w0ByfF
         AOejTghZRJJpa1klSxUIlXczo0U7818h/DFa3GTINp+Ok95dj4XHRvWSGXdDaLJC13j2
         tvdobAAN9sRh327JkVb7QJJsfV74JJ2CWbPypF+IJaUA7EipZTHa7POYfmpZCv/eoJmo
         oruacupcLIqyRC8n6uCkP0WA2qnpz8F5PlStLwuPB5Xv9Xf7GijEAt5lHLdVD7sWaa0+
         9ddg==
X-Forwarded-Encrypted: i=1; AL+hErEw9WtCSZx0TE8J4Wz7sh6CN53KfRziYNyW+OLw8W0Ut9rwUOXOZgK0PZIHqX1zpjff2ad2Oek5/nw0@vger.kernel.org
X-Gm-Message-State: AB4q+uHxOqw6mUy11Yq/GVTLaudF2jHKppQnI/U0oS2cR1S70NWhb28k
	tciainzbNVVvamnCzpKHLTi+1gaXwxCuZPRmscuXuXOIlws238wKO7U77gA2yT+I8XiQrilZCFr
	o38XyAu/KswCNhFQLt09P9ko/CkKPw8o5K1OMSTYsNIMe9TnxMJH+UpqXPo/dM+Q=
X-Gm-Gg: AZFdTZcSSu22scYQeI8oNdCICTQod1H9toQHJXPgYf5G1JJxh3vg0wWZpn6QaRiwmHT
	4Fw53koS7iG/SWYGEnLWgmnKHRXoJ/e0OCPPy+AVDCl8Gza7WbQLsXovo+iGsOEsYukawrpy8T7
	oeymw0Dn0llwEv5yWcPvElElpAYLqBe31uFYo8+xIHSCZB/4eYAydRsfQ5j6WTFBTJkq+4PTGx4
	1HdSCHJAdg9o6UQdmwhdq7TY9bnMis1jnFZth6AxDIluEVhqA42ONIrEIV8KaBRIUj+n1rdZdAk
	vktD3NXr65PDs5nd1EUlhvN7s25LakQPGIkXaPnJESsLtdyy5uZAzXAofYHjaJ+9KM+nucKtKny
	9oDqaIyJ2iH90nEbFzIsDacB9T/F0gzZYYmnZfcLz7Rj/Ut2BdJ2Z9T9Wl7nmGCg3bvSOWjJaVj
	FZvuYAhBP79xi5fw==
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr208229815ad.58.1798539337251;
        Tue, 29 Dec 2026 02:15:37 -0800 (PST)
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr208229535ad.58.1798539336736;
        Tue, 29 Dec 2026 02:15:36 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:36 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:45:21 +0530
Subject: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking system
 from USB events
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
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=4939;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=G54XKt3mnhIU2d/I0ppLX0LbDR6z0hvBz7r1KCMlPYs=;
 b=uIQ/ihX2luqP/dfPyRwCvQZq2mb/av5X2jefJRwhmag5KCZr8HxH4znVP2okqDfboveil2GeA
 INdFUKq0kXCBGqiI4qYstQrq7ynSqtkp9Te3m1aVGBpihcDRZUoMCBZ
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX7wlkoWmNdAik
 MytdpoQt9YeSy6WDIdTGeQqQZajKpeik2QvdVMB2ChbrdU8v01NpJfXpgqH7jQIwr3k/4mdIwDT
 Kjd+Z9MhUjSacSgIX+cRCuwJ4as8X2R2W8CCCmo1yk3zehF3VR3NozNzKv3TrXN+XQyNFXS5VE9
 V0xQeLeYpTA6gUw1lWl5CfLAOMDPMRJjSoSoKqonIvjQeAirRtpIj30eDREIJqFju82TttZb7qV
 HhqLCn/Ecy1uPHv8C/3xcghQD0dIAa1MyXVP3e9Zyk/QokwHm/PfTKqTJrWY3SSqi2PAD+ONXM1
 QlNx05HXpbWxxX9chR7h79/HKbbq3l1wJsCaXvqtpphcgfY5lKchI3yr9+SIbUFImGrPqB9CI/j
 uj/oECDli0Rit0xxDCKnwx+pr/GzgMCH4MRHq5g9Ka/43cWU52G0MqhN9HDBBXAKn+9B6sGetIh
 E1u+Hi1xj+PqtgTNAkg==
X-Proofpoint-GUID: xEw7D5RZcOSwvWG3I38mr0QsKPgge14O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX/HRMtFrmA7Jb
 L4fLCaAewu44n3X3Rcanq1jvCcBuY3M5s9XKJyq835RWo97EabZ+AMV+i4oDKlDeuDq9C2zMonJ
 aAcYiag/CWgtEk1fBlNokaWOAPgksMY=
X-Proofpoint-ORIG-GUID: xEw7D5RZcOSwvWG3I38mr0QsKPgge14O
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b33884a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Wkl-ysU38rP3iHd-tyYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290040

The Type-C port IRQs (VBUS change, CC state change, attach/detach,
etc.) are requested without ever being marked as wakeup sources, so
connecting or disconnecting a USB cable cannot wake the system from
s2idle suspend.

Add support for marking the Type-C port as a wakeup source based on
the new "wakeup-source" DT property, so VBUS and cable attach/detach
events can wake the system from suspend.

Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 4 files changed, 55 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..a3bbf596136f 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -124,6 +124,23 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	return tcpm->port_suspend(tcpm);
+}
+
+static int qcom_pmic_typec_resume(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	return tcpm->port_resume(tcpm);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(qcom_pmic_typec_pm_ops,
+				qcom_pmic_typec_suspend, qcom_pmic_typec_resume);
+
 static void qcom_pmic_typec_remove(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
@@ -154,6 +171,7 @@ MODULE_DEVICE_TABLE(of, qcom_pmic_typec_table);
 static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 		.of_match_table = qcom_pmic_typec_table,
 	},
 	.probe = qcom_pmic_typec_probe,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820c9187..f4245a18be07 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,8 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	int (*port_suspend)(struct pmic_typec *tcpm);
+	int (*port_resume)(struct pmic_typec *tcpm);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..599ad1a945ba 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -701,6 +701,34 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	if (!device_may_wakeup(pmic_typec_port->dev))
+		return 0;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		enable_irq_wake(pmic_typec_port->irq_data[i].irq);
+
+	return 0;
+}
+
+int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	if (!device_may_wakeup(pmic_typec_port->dev))
+		return 0;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		disable_irq_wake(pmic_typec_port->irq_data[i].irq);
+
+	return 0;
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -781,6 +809,10 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
+
+	device_init_wakeup(dev, of_property_read_bool(dev->of_node, "wakeup-source"));
 
 	return 0;
 }
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
index 2ca83a46cf3b..3bcceae3b674 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
@@ -32,4 +32,7 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct regmap *regmap,
 			       u32 base);
 
+int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm);
+int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm);
+
 #endif /* __QCOM_PMIC_TYPE_C_PORT_H__ */

-- 
2.34.1

