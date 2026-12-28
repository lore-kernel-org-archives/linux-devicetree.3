Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465891;
	b=ASE21S+Q2K3Gd75xPKasLGw/KCBMD8W5eNDmlsq4gNbkQuWB/8uYYkoHIbeDWBQEKkai
	 /0vZ7zpbsZzxGv1clExnL/9Tpz4EV7evi/zEzceGcTDMOcSHjS7g73qu8qzCOeOYlwbYo
	 oL9qQ7VuvGz/ZUwea032lgorkcHZ/M2j15GQ4iGhYIzEZFTJgWNAGcCTiMHoZR52QiXFe
	 BLsxwQUwyoPLRi1/MOA4zWab4nFkttW1BYaCUeKIi1t6vgxSSgq1leXR2FqLOkU5rfra5
	 SWWOhXV0zMI0h/OvfhH5YtwbP8IIbii6oh2Iyr5gc7zx7zZCbcWRwqBhk1PJCcDJ8SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
	b=DWW/HQ4hSzkamldOzly3cQ9iVFyQo4hRgIhAr+yvMfGf4b+2GPJdENmhk3t9b8/3tBcn
	 J62M5+5wu8Io73+9LgvnLwIpXJoQE4jvZjRHmguUXAM2XlicVOt7P+hDvSCQUnwjZB1Tb
	 HNYC1Yad+yvZY20KCZvpOUu6KppSES37UAt1XHoaomMjzdkR2rbpBiyKe6+A7Fncavv3N
	 +pW6X+fzID7sUzSYkERWEvxCCzVD/RNiPTAa/dWCTkGOjhqkop1mJSd1RbBhiNCkBfPZo
	 PvVhMb8nO3VYxZIfal2ItXTM4aEnlt9bFhKkVAKYnaU7YVpYMg4BGGj+jhD6AoWKAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F8C606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F8C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpK1a3147865
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CVOuhftW0AA
	/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=; b=aXGtxnYZyP8KwoKXkERHwCKnMC/
	E5BEHYgo0z4rODmx6n9CfCUD/KrvzcgiSNbM4kRWNKH4m9XZEQIBBfGW4jXWjPNF
	b0mBsa44oiMFmnCMZOe+wDpy5eQ577IO1x2pj1eEmSBEGhMLFoUnf1wdEHV3T+Oj
	VVHvGwzsQcpRnqH6f/JQMIYuUQmH477MM4K2XcnLoxe0Vcjcq3b4SHHLArs3pKOI
	C51SR6rPvDgHPRWR9cC90KW034WX4uyYf6vEoH+PRASbSdzC3xKSxK6Ew+Eyf+vZ
	C/FjxDxv/B1g9Ln9V0+jwghFGQ/3KLLWKZt4gFoYakUL0D9RTNQXcvW4A9g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0wc36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so5887852a91.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465890; x=1799070690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=DKWv6UeOkKokyR5EpMA/EKIHUvYs1RUosOyxMSDNoaSKpQGhPebkBXPD6HPM9AlGzi
         tr1uzwq/SNlNEzyBjvx/ElWF420dF9KOmxfk29/VQCEuPH4ElUffGybqYrphBREJevla
         6RlWnQcW0RWblhXYT2mbfhuoGQbJGfW7KdAVMTqfYLu5Q0suZEgjoya/qShVNIpN0OiX
         TRtBC7e7zg7QT+f1UaoViFoyFqHFHEJ1MgCnwcIty37IreCK0TUMzAOcgnwK6pSWeOmr
         imh4oBQtnt0wSjkeWWxy3uRp2IU7Iu3SCYZNzUegIUAcmob6dgCpUUjVFOA3lwVfZlXo
         7nlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465890; x=1799070690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=aFoJx+X7HEWYvn21vofupjF4B2FfbyfkSprs4HiB8t5eOoymRSXv0oPhu+nYRAVmDb
         DozewG0YdLwB1GO5Jh9FblbKn87vqdrBrkjbEzvEHHUSQmGM9naxB5lac5T4YevPw8K3
         4ETdlsCSNbdPaown03zCp0wfZbJFrO3z66hxkViPkRzbVJDHajzANg3x2WSoIAXPno/o
         zwoFuMjVQ3KmPz0DwH1ErhTXxrkWHKygPP+EoCo28lPfYxVWIrmTOpJX7PY5nXRnveek
         lXArRoksacK/GuuaLSnc1bzH4p7/OW5dFpJzWZMIlDGAfRNqc2X5qc3ULR8OSkDky0qp
         VHyw==
X-Forwarded-Encrypted: i=1; AL+hErFZ26vy58HhNlS7YgTcHpkjJKZtvty5DZBUg+TJ/6Twsw8k90rUE7C3LwP44WRVK9ZGEnuyh3TDTP7h@vger.kernel.org
X-Gm-Message-State: AB4q+uEj189JfRqieti2XuCTji+8SJHuaQOTU97P9X6d7a7Qfd6ZsUlo
	bkBFq4oY3TWtF3K+3uS3wo/Fojw2iaY+FX/cItYFwojAWrPEEMZBqSCHse9vDWfoLcMvxToPm0b
	Hr1xDlZiPiUG8rztSVBOYEt5mZlm45jMFohYrux9Wt2t4WCyWx18+Oju3fRLQrgcE
X-Gm-Gg: AZFdTZdfyDsRVwkkGvEOQHXgsyjtAFWaGxNsqYoGa7Li66Adr4fl+Dtiza/siJQNNPO
	vjVAIXChVyx95splqJKnzcHqsIBd5AphpwPne6nWytaRWApXbCZ5hG1c3beyv71Zh3tNrYc0pRh
	vQ1pLLcBkiVsbckHEqVLZAa6tYo8ezCqEkJcJ/eAa4r6Foon5AxgMFcWn/Bcp7IguaFslMDMCM8
	3jRcS6vmj1c550CFkC2fShj8wruGCSD3Es3EhP5+bzIwIhBXWF2ao8pzYVJoe9KZxmE8X5mBaDa
	Hbn05C1aVtLTZR0gAZf3JIHHImZNpu8MyMS5PSHBe2s92VkvYq9FwG1OzfQN2x1XqBuipDRxoNi
	kwADmHcAVD3vp9E61z6o1B11fqt9lar7PHEjb4II4ZIHJv+4fdweYOq0mAjQxPE3icPVKcBJhCi
	Zysab5MvIkgol4mDg=
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030992a91.26.1798465889630;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030971a91.26.1798465889118;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:28 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Mon, 28 Dec 2026 19:21:10 +0530
Message-Id: <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b326962 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXwyQxOQ0QuZAv
 aSAfo2WHFQ/hehPLo5d30jRsTjAFQHtbR+R6uUjtrREYscIbWEg5WO3C2j3xDuQoaADsCFCv/D2
 67LbrplKpLbowXBuuOqvYVpaD3DJ96rPHmUmyhmTF9/vqXsA6I/wgWOzoebnNeqsFJx9hBsyE/i
 h4kpdhIt1XYCwEIw4eqBI3TcoEBaQ8zyCpyQNd/T7sXTJf8T9nXID2gplJH4w9iAxW4uXc9xXn8
 bkyekaIZkUA0+CYEvcILDJlMImrAjA1N5dduJuEEYGaEfza7sGJ/hzyQUJ4mRwM33XPehSULblu
 7iW+RLsdNTQKOhZCAFC+tJ4gKVuOfFT+m157brZPy0kNIgDyZ/FGzcshtlOzw/4HliZqjBIBSP2
 iPySUA9D3XHYpufQSXzjI0MsEJHJ/vacJlB/HuJ1QfYuk/R+ZFcgahJxCcTGnPqqfW6J40gEY1/
 E3gdb+GnHaqZm4Zyc0A==
X-Proofpoint-GUID: NzuQo0TXHEwDk6ImJbxCEOQK0idyG8R4
X-Proofpoint-ORIG-GUID: NzuQo0TXHEwDk6ImJbxCEOQK0idyG8R4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXxDuHdcbw6DPt
 0a3BhMMaOylYtcQjSesFaQnhbkCxAxlSo6WpO8j7yvFChgW3aF9UeqaV61Z+E1NQ2XYKz1bFaMe
 wqciOuQJPsnwEblZNwYrGpmsqXDzD1Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced. They stay disarmed until a later resume succeeds, after which
the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d9f7bfcdc0cd..d17bdb218c97 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

