Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010390;
	b=ZQEyvlgYfEGYqjFw1X5XIpXExe26wLHP5uccaQPCyZY57tAdtl970P0eEIEk5SovaNig
	 7+CrdjXBKN31rbfqGe/P8IzlYAqTZ8PpoaXQ0lpBjmQs2nKy40ojeRYCzSvMWCuemEHyp
	 9LQmL6a3lBiP2jkH+DGN72jkD9EZhwFTyE9G+Ydmrr6rrGC2Q0g07+0pvXvXUcL5NuF3U
	 17Yxdt1dL68ecj09uJTTgLEKE1UE4TRUg2eP15eQzAcZhT5s1wkPyeiCvrD4uH9ZmPSIT
	 L/QHJX/moghdQbSGs9u7uLA/bBbpa/RuzrEvosR0Lv59Pk1e+Dl5H2znkUFpNr4ffIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
	b=F0VdPi50+rh3/njsbuslG0VqMxdmqsbEBwlbabQKJpIu/vG6WldLm9e/0SnLLnZY+UmP
	 kX6/iC4R2YuM9z53UuBYlnV6XXfO1cvCtbTXB1T9kW1GjEyfnkZNL1TiM5lZ1kO0pHyGw
	 4z7yhKwGqR4FwmF9bDG1oI+/nYcd17yL4ZTXTDIszE+PLl4Si7cpvCMUGbAr3JqW5FJX5
	 7a/NyS0srvVIWeeoAvzQ1rax3Njr2qhdUdjcer0CQamfQ+IBh7nY5nn+ZshEV13SVDZxS
	 Z+uqkkAXQUBqlJcecqm9LHAMfwh6jtImF/v+mDpetJN61zWLAkkDjmix4C44z1O1UBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC8D606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC8D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso2046132a12.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:19:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010388; cv=none;
        d=google.com; s=arc-20260327;
        b=ZJbchcxFQDHQWqShjVcp3Az0FJ/cWYfofS1VyDgU2oXpdStr4zMrP/om9wjUZ9ian+
         92wDyO9fLjKdYqDtzbii18Krm73tq0pGSe15k7K11z0bebdWJk/IcO4RJmDgoZvm9VJe
         Djr2zVGETFuHFW987z25Utcz+09jNz8kV4cVUpDc/IgLjIW/sjZxhpw8ViCV6As6+ZvF
         kXWHV1fPc/eUd65pXBHQ0+1gnwjMbo6/M1VWSm52tjG7x+Fp0FYONDZbh8XtdyjqkiGO
         25xpcmeVTESwxXeNfd5eKl/VIfNWiObo4msSxz30MByQXaVN2cVA+4kAe+EZBi/iMA58
         JZCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        fh=Vmtmbbiu+4qOtt0X4MtLHPbqjq838Kzxy415h39fkSM=;
        b=sfaVxyHISOmoMyJjwOzQFO/MHIklBybZRvha81X1TXtu/xjearPVaxSyb7KMcWlXXU
         wtyAr0lxdYiwYLGLk4XBFPnwHIVgENZiow3TxZ09UMqBD6cNyjDSLlL3lxNAHoGWRLRi
         046ApZAeInpElmE+IuMkZl/YmQ8U9uMF7DO6synIqLCe+tvobMGRUhzoTRboEpQsLjsY
         3PfeBci3cGl+9c6dT2Pa6a9HSEwsbY88nP19ELpvBUZDshg5LAlpdNjEAkXlTIkyjNxX
         P/Voz9pUW/KTbQRstjCnDNMib4W7iKtypE5jVUopYbynvbQc+zgKrrsqqARfRb45eRYC
         1KLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010388; x=1798615188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=dqWRV2RxMXbqt7UcSZQ+Z5kt6YMpYMf0S3ro/aXbaapbbDLjVb5d6rLRkY+gynMLYg
         CPlyP7EJQyCxIb7AIidP/iKe6ptDmrpO4XByibJTfGC6uWDCv8hEwz+Kf4ktPEpaJD5r
         j5XMzjfUyVO+7OZGzbyCunbyJWIgyUsxi9hkiS0GN8znGFI4dAeliA4+6cY0VxBVLRQJ
         hBAPdHq8vWr/5N1jM7Ti5zBS3VSPcyGPdga+kW0j1/fEYpATaGpr6ahcw71FgXNmbUWY
         DvXvjDMjX3s95k6IDsgwg5LrDzvqQSpI1dJtr0mXtPIcZgI0ctZfg5JVCCiVinUAultw
         gnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010388; x=1798615188;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=TWnNyzDP7lrJWu8cDdzzvdERkKLpnMfrKFF7vyai5poJZcnC9Iwfw7tHFV6H8cJdon
         lH2NmcxETMX7x8q+q86zsUKIugKfsPYWNug6YFyvv4wAWQrXyvMnpeOkTBTNfrugJiwo
         1LgOPDJsX2m0HdaKS5EtI5cL9T67PrnB0RgupdnVdDr5RL0QARAdr/nkry6rt4OtQ3ps
         Ng1zPEP2j93x8XzJs3I6h41YFKD3HzVO6y3XtYI3l2njYEEtH/IwO0Ew/Ymr/rWKeYSl
         Gi5ZaqmdUF1HDeIB931AWwbUdkfldqdJTRaGmE9kpORkqpKd+xGlFlzCBqLRE/r30qkv
         pDQQ==
X-Forwarded-Encrypted: i=1; AL+hErFTqiuQwcrJATwoMwJVKwaZoF63hU6bDZwUPG6FHtkXt1azsMhQm6ARAlcmFCusPRndD5J6PlLyreyI@vger.kernel.org
X-Gm-Message-State: AB4q+uG6A4KDSqqGqpu2/azDiA9Pb3OTkfPAxEI5eHUO4TFnLsxQTjo1
	lu+/K54a4tYLBM9yIkACt1k6qHP98CyUapDcOpcSPnclKF0Vx9TlsgXo3juH12+P+nzR0yVEWKf
	vRbK6l1ccYd3lDs5YP/9yGYI2WQlhRDs=
X-Gm-Gg: AZFdTZeVzW/dTZn+YfuxGnn/htqQTy6vZMNfYfzs3jFVyLlhIj3MMyAMKKkM9YwFL7E
	pjPsmxUByW8su43lBXOieHu65gvQr2ry/BeHkGMDyvITcUSnJMgQOkcpQ3285w6n6Ips8k9cl7u
	xTKVMSnwtbdRFvwCf3KaKOzwn2rbxs89UzNA4fFg2QNib+tgwyB0o4LYsC3yE6gCir6YXazZ7+R
	4PwWybSO+XlpIAm8oGHQls3LOa/jxUS252uC4h2LyUDZOvqGF0rCPjwxX1YxKNYfo8Qw5bgw4Wx
	lNTYfHkcwp70Vix3pY0kCMUoQuXTtuC0pZYYB9ZpQbvCQCHP44NAzAqhzbYmL+xqCgNTAW61ov7
	TRNEROBZMZp2CChXlkmb3ioM140I1UmiMuztuNnCuE36871bH5FFv0lYi5Nl4/xO8cKCSgWk8+v
	XhtKm1APcZOh7O9bRdduN5qm6tOXzTxz98/yIVYqVkct4nUNvmKgO2u26CfpTnyj19GejIGETzs
	9vTnx7l06+ZLvol80EH/p+VuepaRL8c66wyPGSy31PtOxcs4llP14PlgfxVUWCEK35y47iT1y6d
	GfxPVQ==
X-Received: by 2002:a05:6402:c709:20b0:6d1:acb4:fb95 with SMTP id
 4fb4d7f45d1cf-6d300c1a874mr1934998a12.45.1798010387559; Tue, 22 Dec 2026
 23:19:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:19:35 +0100
X-Gm-Features: Aa3M54rjyepaoxQl4sGHXwuDgI-8iMJPvBVI2AX9DaIkyIE_W-vy6gvQ_7qhT_E
Message-ID: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
Subject: [PATCH v2 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

v2 was prepared with the help of an AI coding assistant; the submitter
reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
