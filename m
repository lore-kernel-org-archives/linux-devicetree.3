Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465902;
	b=UVkPk3fPYpWvuKmwKLGFINS8h//kd9jwuIPdBQPQSmX5BX4wGZTdKAdOXZYZxhbZRp9y
	 /ojozQwtYKpK5Sso4vfmw3oL+YHCt2gvTaCSyolUBl5gPnWSUS3lC35QZvtCDhfHbUtXI
	 NDHZ4R5WKV7oxL/hArukMnBXZuUXgeLkXTe8pFiAVMahWMwYWUoVNpJ9ZXkElU2wOzh4r
	 zR1ZC8NfauOFDxadvG6Fcrg8eAZE8myzdGfyZeew14j2/jTlTEarHSbYlgES+nPXgTqqE
	 ecZZ2KRL4vYmIfXkG3hLub2D+BTvKKvQ8BzjB9ZrMBu/xKG+1uvU8XqS75lNJMA90yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9d4+7ke6Uwo0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=;
	b=BRYnKf4yAQPgtc1GpuG+RWIya6D4mGyA4gXpqxqw5IHyYHA6ESXpYxAbMy2ag//KdIDO
	 7sxWUhkXBi96BEn7pOdM4gubHdngFGfI1gPT6/MqJEy96m31n5oIhGSr8/8NZaq+uakF5
	 p72Qm92vT1pQ/xC71bjhv5nHPz2njUlB2F0Vq1KM6rKwv1S1OLXa1vp0CWn7dMLHM4n5c
	 l5c6ruc4y14u+qkE/ymAbOKPcEFx+p2gqcPabwhRXNpZ7FFWgYFbe2Zmg2Ig5zbU0hnaQ
	 1o85ZS1/5t9VqzK7essJ50cNgQhb3MNrVpRTB7abPxFrQnBwdzfl0ig0t1oLH0O6Ong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pT2+gojR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RvY0k+OX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10616606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10616606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pT2+gojR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RvY0k+OX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBr82N1911548
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9d4+7ke6Uwo
	0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=; b=pT2+gojRCtQsNZpUWzSY1AU4Nth
	JhuZhNjkIp1R0oIc/XRl0B+sdi43J6RqbuyP0e/0y1cn9q+h1Vg8TMW2ZgtxqiWR
	IAi26wn/UOXCp4oUKEbZ9peebME1SjBOUh8mXwYyOBsY1yvjhGOha9UjO8Bbvtlh
	R/pnAadtvl2DjjyH09h5o5r/hZpM4h8aiuQjipdXr/+stMUt2/zYyVsD2vl330zZ
	vZvllPdOw7cgCeAPJW87+BFQX/OeZxb7F5rcoDsoN7FL41k/gdKdQ+kRMagPjSwG
	rolS5KMa3PGWyNj/X+RJrODvGjFeyHuwROKJbTJ6ayOhSd//3j88gaW0wmw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfnatx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so4820481a91.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465901; x=1799070701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9d4+7ke6Uwo0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=;
        b=RvY0k+OXO0V7PJRlJU3r9E38N+zEJyjK1EzSAN3CJyibuL5GB/I8ZBcTjj14O8fiWI
         7WbFsrrVHPd3xysnq/3f1b9F47RM3zKS9xNwKweroOAZpKlF3eAjD6XOWv1J5Np4gVPa
         flN6EKq1XuQRnTR8a8blOjNmCCZEp07MpujOK0ikVd1nIji25mDzOL0hIHFw1OK8da20
         5hBRVE+8jbeMNHUCvJp6cBtKISMOC9CFpU0xbj+SfiuJMnXdxRJHmC4pp/DExmtahxSh
         Xc1cYUqL+h9vSI0pvgWfdxmsaFUZ5nH8cgcM6ka6cA5ea1LYg1QCCERe/UYfzbgUr1W3
         NkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465901; x=1799070701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9d4+7ke6Uwo0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=;
        b=PX48ZO8wzBFmvVQt6VkMmLaS+4U1zrCdegY4P0ypVg4iGXOJKtQqsh0oQa2UIosiqq
         Rp73JSFmyeciHf0l05EcJtMvDhPHdYQbi6P5Y+b13O8GFgBmRR+qzxL6ubSjY0pWbzri
         1QBWESdR4YXMg/kyyQo6kDohbKKcmQeSVTtWJmFw0aeGsGi4aJZ/Etiu+TzFzQ8sEHGi
         IhcFaDW+RcVFvlOLGOeXMpwM+U1cOqI0A/bxW+Wlf5Mx5iZakNfCHjib4eEMolj1k1Pq
         RXUAZWDHJQrbfBVhT/GJmGHC/fh/0cwM8LY47tFXq1Cxa4BAcKHYXAlAMZTLH71cmXY6
         kVmA==
X-Forwarded-Encrypted: i=1; AL+hErGvmRWrhpLjdJ/RVgtrBSGo8Z9hf6bwIx+5h0mJzumXRFXtJQfO6XTWOMRsD88+dogGEz5xQn4UZqTz@vger.kernel.org
X-Gm-Message-State: AB4q+uHojhE20THj6LaCff0+XD0zUxCDSWJwp+UY5gukHXWox9D90p24
	NkqN0irB0mFePYi6lGDWSOpghR1Z9VG95Ioc3zfC1WuGrgD2DxeugUNZyJxnqOWAxDkEzQqju6J
	I6Jq23eShCKmLyHG6SzOukj25BuTsnbPYbLyv55KoB9HRJRoQQNWwARtG1Iubqchm
X-Gm-Gg: AZFdTZfZ3EXerQTzqP6VdhN4FsztlQp4SqbekKxUNdWu1WZUd0x9IEkXHpdyoLJkmGq
	nFvRBPUCvb1OwU7h9BEnSzhs7rk+tXeDlkBt5iT0jIIxmXiXkiKrYst+lcvRCD6O+XjPuMsbui6
	mJkYZUcYCD+AmLiaYizyYJLbDGoVALjd6wmGbEZWdvf2+fVyB6e/D4uagVM7NCDbd4N/CVb+Dmh
	UWAq5qN/HDPtvQ8Kz81RuvHuMIEbSjR93E9cnfmaLC4CMMgobDglxu0+ed5c0CSCM8d+aVsPkTh
	RoM2s0pbBGCPahzf6vjbAbQbdkORYwLwgHuii6hmlMFU0AKW60DAEwmIy3xKbvpcWq8vlWev3+I
	rfVoFdVAHlwmQzYNp1TSUlcL8/jB/hSBeF4dhqnWthm2AEaUvOuJvdWZOXjWsFtKW+M66wdAr20
	LB+Ep/3jDsyWObq2E=
X-Received: by 2002:a17:90b:578d:b0:3bc:7388:c1e9 with SMTP id 98e67ed59e1d1-3bc7388c3a7mr3963063a91.2.1798465900398;
        Mon, 28 Dec 2026 05:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:578d:b0:3bc:7388:c1e9 with SMTP id 98e67ed59e1d1-3bc7388c3a7mr3963044a91.2.1798465899802;
        Mon, 28 Dec 2026 05:51:39 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:39 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after power loss in system suspend
Date: Mon, 28 Dec 2026 19:21:12 +0530
Message-Id: <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX/FMKyHiSC4CH
 Ggk87ynNyWE684M8c53pBytrz8RugZQz3Pty4HcWBtk6i3AQVFV3SpUKS7Ed+XZnasJp81u6Ai0
 toDaXFyOWBZjm3V7t/qYYZjIUi0hVCTdf8X4ewyDX1G1wvwbNnZnjkjqkiRiQcTgqlvguo7v1fd
 f/EmDVR+ZV+9BfvhlPtIL8LPgWpBqgFLp06rKn4gK4wrBBcN9qaMHvnk5VhO5thoqmzbN7kGyVZ
 fArZqjCSx6E8tmp5reQiKo7SSW1Rh9dokQiWPWfaolwrykpoessh/cSpzDjrRlNyJTmEtDS5K6c
 GXGNNrFJgAZQmYA1Qt4EykH6TzsHOnjCXKYEGqcSUVlurkvGebT9yHmBI/iVkmazH6xU8Ufr0e2
 Mqd+hSknaC+MfX0v4qQIHw4aqhji9C3X1EVTC5vhYshwmZnf14zMJJc/q+iI/TmrqMjT7NI6/MZ
 cjPzNT/S14+/7Jka01Q==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b32696d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=zc0avqdavqux4FUXZm0A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: -NG-TOHoTbUDEAucsFRlGksBdf-ziLJu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX9oGRL53qvXxw
 KHZBCpaRvqPZ5vq6sLa7u1Ubk2IA2mv0ZWZEMcCl2CdHTwyhQp3JJ7xdRoGrT8GY/WgfY0Oe7R9
 j0zkG2qEwr9v6dGapA3hIrh6o01LEEc=
X-Proofpoint-ORIG-GUID: -NG-TOHoTbUDEAucsFRlGksBdf-ziLJu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

On SA8255P, automotive platform requirements call for powering down the
controller's GDSC and entering VDDmin on the APPS side during system
suspend. The controller therefore loses all of its state across system
suspend, regardless of whether wakeup is enabled. Runtime suspend does
not remove power.

Add a per-compatible flag, power_lost_in_suspend, and use it to recover.
The qcom,sa8255p-dwc3 match entry that sets it is added together with
firmware-managed resource support, which the platform also needs:

 - Assert and deassert the controller reset on system resume, so the
   controller starts from a known state. Skip this on runtime resume
   as the controller keeps its state there. The loss is recorded at
   system suspend and cleared only once resume has completed, so a
   system resume that fails is recovered by the next resume of either
   kind.
 - Set needs_full_reinit, so dwc3 core powers the core off and
   reinitializes it on resume. The xHCI host is then reset as well, as
   dwc3 tells xhci-plat that power was lost.
 - In .prepare, resume a runtime-suspended controller first, so the PM
   core does not apply direct_complete to it. The system resume
   callback must always run to reset the controller, and system suspend
   powers the core off, which accesses registers and needs the clocks
   and interconnects that runtime suspend released.
 - Do not arm the wakeup interrupts on a system suspend that loses
   power, as the PHYs are powered off and cannot signal a wakeup.

This follows dwc3-imx, which also sets needs_full_reinit because the
controller loses power across system suspend.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 74 ++++++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d17bdb218c97..e310d6c9a3a4 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -70,6 +70,10 @@ struct dwc3_qcom_port {
 	enum usb_device_speed	usb2_speed;
 };
 
+struct dwc3_qcom_priv_data {
+	bool power_lost_in_suspend;
+};
+
 struct dwc3_qcom {
 	struct device		*dev;
 	void __iomem		*qscratch_base;
@@ -89,6 +93,10 @@ struct dwc3_qcom {
 
 	enum usb_role		current_role;
 	bool			has_eusb2_phy;
+
+	bool			power_lost_in_suspend;
+	/* Power was lost in system suspend and the reset is still pending */
+	bool			state_lost;
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -380,9 +388,14 @@ static bool dwc3_qcom_wakeup_enabled(struct dwc3_qcom *qcom, pm_message_t msg)
 static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 {
 	bool wakeup = dwc3_qcom_wakeup_enabled(qcom, msg);
+	/* System suspend powers the controller down, runtime suspend does not */
+	bool power_lost = qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg);
 	u32 val;
 	int i, ret;
 
+	if (power_lost)
+		qcom->state_lost = true;
+
 	if (qcom->is_suspended) {
 		/*
 		 * Runtime suspend arms the wakeup interrupts in host mode
@@ -397,9 +410,11 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 	/*
 	 * Only a host with wakeup enabled keeps the HS PHY powered and parks
 	 * it in L2 across suspend. A peripheral disconnects from the bus and
-	 * powers the PHY off first, so its link never enters L2.
+	 * powers the PHY off first, so its link never enters L2. The same
+	 * holds for a system suspend that loses power, as the core fully
+	 * reinitializes on resume.
 	 */
-	if (dwc3_qcom_is_host(qcom) && wakeup) {
+	if (dwc3_qcom_is_host(qcom) && wakeup && !power_lost) {
 		for (i = 0; i < qcom->num_ports; i++) {
 			val = readl(qcom->qscratch_base + pwr_evnt_irq_stat_reg[i]);
 			if (!(val & PWR_EVNT_LPM_IN_L2_MASK))
@@ -415,9 +430,10 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 
 	/*
 	 * The role is stable during suspend as role switching is done from a
-	 * freezable workqueue.
+	 * freezable workqueue. A system suspend that loses power cannot wake
+	 * the system through the powered-off PHYs, so don't arm the interrupts.
 	 */
-	if (dwc3_qcom_is_host(qcom) && wakeup) {
+	if (dwc3_qcom_is_host(qcom) && wakeup && !power_lost) {
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
@@ -445,6 +461,28 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
+	/*
+	 * Only system suspend loses power; runtime suspend keeps it, so there
+	 * is no state to recover on runtime resume. Go by the recorded loss
+	 * rather than the message, so a failed system resume is recovered by
+	 * the next resume, whichever kind it is.
+	 */
+	if (qcom->state_lost) {
+		ret = reset_control_assert(qcom->resets);
+		if (ret) {
+			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
+			return ret;
+		}
+
+		usleep_range(10, 1000);
+
+		ret = reset_control_deassert(qcom->resets);
+		if (ret) {
+			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
+			return ret;
+		}
+	}
+
 	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
 	if (ret < 0)
 		return ret;
@@ -460,6 +498,7 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	qcom->state_lost = false;
 	qcom->is_suspended = false;
 
 	return 0;
@@ -706,7 +745,11 @@ static struct dwc3_glue_ops dwc3_qcom_glue_ops = {
 static void dwc3_qcom_fixup_properties(struct dwc3 *dwc,
 				       struct dwc3_properties *props)
 {
+	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
+
 	props->skip_phy_init = true;
+	/* Controller loses power on system suspend, even with wakeup enabled */
+	props->needs_full_reinit = qcom->power_lost_in_suspend;
 }
 
 static int dwc3_qcom_probe(struct platform_device *pdev)
@@ -716,6 +759,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	struct dwc3_qcom	*qcom;
 	struct resource		res;
 	struct resource		*r;
+	const struct dwc3_qcom_priv_data *priv_data;
 	int			ret;
 	bool			ignore_pipe_clk;
 	bool			wakeup_source;
@@ -727,6 +771,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 
 	qcom->dev = &pdev->dev;
 
+	priv_data = of_device_get_match_data(dev);
+	if (priv_data)
+		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
+
 	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
 	if (IS_ERR(qcom->resets)) {
 		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
@@ -907,6 +955,24 @@ static void dwc3_qcom_complete(struct device *dev)
 static int dwc3_qcom_prepare(struct device *dev)
 {
 	struct dwc3 *dwc = dev_get_drvdata(dev);
+	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
+
+	/*
+	 * Resume must always run to reset the controller, so don't let the
+	 * PM core skip it for a runtime-suspended device (direct_complete).
+	 *
+	 * Suspend then powers the core off, which accesses registers, so
+	 * bring a runtime-suspended controller back first. The PM core holds
+	 * a runtime PM reference until complete(), so it stays active and
+	 * dwc3_pm_prepare() cannot request direct_complete, but it still
+	 * applies the wakeup setup that complete() undoes.
+	 */
+	if (qcom->power_lost_in_suspend) {
+		int ret = pm_runtime_resume(dev);
+
+		if (ret < 0)
+			return ret;
+	}
 
 	return dwc3_pm_prepare(dwc);
 }
-- 
2.34.1

