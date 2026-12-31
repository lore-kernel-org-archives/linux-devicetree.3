Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699525;
	b=I4jIUcrVqgmcgVbO6FPHv8ZyAij7MKUGpHphra2ew/Ha6Q9DMunGYOLeZNBbexsNP1m5
	 4smjcg5JlQFC+fTILBKnuiCI8vZsT+8IeJZk27U6wt4wk5aDvLWcEmxUVX5U77tIeX6p7
	 V/bF9C7N55lQuUqIM0k6SeOg/nie8dcal/NcgTyttMqMFPzrBt7jBAZFE6hYKVscJ/nAQ
	 QcVzcR57B7R8Cw+g5LGJ5OB2ESLIlJ1lA6XJn4ms1dIvgiBDIy0AaJj1tJRZeFHYMVBLe
	 JkBoi1Syqg+xzPaKgZQya95DW1+NnT4HpvjcBFvzDlM3r6SSlB+0WDSDe+8Zk7iv/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699525;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=tTGPDFCaYI3XchewSCXZibuP0Z1TtJ4+GH0DKVBONmE=;
	b=s2GWlASxYAuVvz6YuRx9ufrwnANdCTmGx8vcgJC5V7M4bIUq4e4wYF0aptGIde36KRr5
	 SldhAdVKX8c0vPahJDKvYD3879zFRl0Qx3hrKBKKscnP01AvXUl9SCmQ64xDv72KjWh1x
	 949kRLrtIjomYw8JNuzMc0aO7EKvI5ls7fOnmrsz2OYpmV8M+dz+evEfwcWAuPHiZ0qUm
	 WKcRTmJBtd4QQ6Cwe/3J+q/5YaylWTt4GEcgFJ1zJR3n3J+eVZjM/ddZgY/l/r0bgyETY
	 XEjISSnwlHx9Cb5zGyR2kYmifsmS4aFyhJzdn0BsLZpztcJGm3uVF/i0I+xsuWr0uFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376C2606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376C2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798699514t94f98207
X-QQ-Originating-IP: oPBmeWYKwcnIyrLXHRbSeAVGDTePm3qXftDTornzmOM=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 14:45:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14390965779219674362
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:34 +0800
Subject: [PATCH v2 5/5] firmware: qcom: scm: Allow QSEECOM on Radxa
 rCore-Q8280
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
Message-Id: <20261231-b4-ps786-dts-v2-5-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=943; i=sophon@radxa.com;
 h=from:subject:message-id; bh=K3uodKk4SUL6WPo8V1W7qS+TwYuuASj6S1S8wtpdfps=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmP5+c+XFKM/J32u4vv+8t+aW1+cWLzWz/0z/GnZjKz
 30/RIjlXUcpC4MYF4OsmCKLQjzDXPbK3GtPxUr1YOawMoEMYeDiFICJ1Okx/E+eFcUced3XaePj
 2SGB1VJVc3yuSUu88flRvCnnSodPjRIjw7y5RlNe3qsQivt8OUlYOHXzIkX1z22+xzzDhPQCE5u
 6+AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MSstRF5C1p/jVQMg1I4vliAYq+dLaD6rOKekUEvoFzSv+KutXgWlHcj0
	3GLUy6/RRcKOS8XMBM7NZGsZWd1QLqvOHHgaGRcdHArhM1tASSbIgPpneeo7AqwJzTJCon9
	5Nne8W3vY36o+1GGetvsUou2o6+Fphne0VaMmIeIiND9SwnwippwpBPp6qetXlvoLK8jBKi
	UxCp/tz2rU74XZ4TPdrPabw7wy7S0H+Xmyo3QdsY7A/sCczRGdBjsVygrD2kbFB/yD+UC7l
	5YurdqKUfePckEUnEAY+e2b8aXzj7q2Crpefd+yu734xp+BBx9GXlYK4p9KKkVWe6dFdDbn
	yxc/EiA0NgHbO2ETi11HI+qmQ3rxk4hNjVagbPgugU5Ixh33TcNhuNFH5t57S/9pmHRkOv0
	ZfoXUfLyI2oKsJm1xVIb7/LMLPznikCID4RilSvd4UacfjxY9uPtI5KN89lbbkScLcjvgpD
	1vc+s0v7xpyGwwyuAiwT2BDEjVrjIW7rWQCKRbdZcYnIyg7eApzbuKIKtgqFuv/l0ZTfpwB
	byoVudjvQ0Jj6FRb4lQXjq79TCbrBMQOxT/npf9OWwKR3wFuI/tib4aMXjhJ+F0djlp6Ngx
	sgYnbUzyxrY2dNFVK8WvDHy8ZBnnNpUBERAVkjVvFAcWHb8AxO4uBUY3rWwQjR4nbn5d6b7
	z9MsUhkhEisPcLn2DXYhPeayOjxIep9iQo8seLGFtC4rtsZ2zBu4EhL2Ibcd/A1DNJjgDBb
	tKhmAI8xipKXFPgzQ8QnoOZTzjnInAD+O2e2iJWb4afTN8uCvljq55zZAesW+zC8s3uFacS
	0tjZvxohmqgs42ug9cQInbZrRydYfG5ZkF8sG/f7Qtt3quK2DX+KM6bPRNBr+4NBQBj0bHf
	5SBp+VqVDZnE3iUQXutXUDQDGUCd9RqomiIOYCpT0lLOzDhML2m/3dlmJj9XMae98b5+Tqm
	h1GrDpjdaZk+zG4k4mEt/2w/rtg8ptgZu+TBJo+bDxYuk/VbbTaqDLRaNzoVyI63CMiz5Vm
	ivVsyw+iPRzX5EvJ27nqsammfUayCivhgVatao7yjkLpMxe6bO4yji7AczqWw=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Boards based on the Radxa rCore-Q8280 use the Qualcomm UEFI secure
application to access EFI variables. Add the module compatible to the
QSEECOM allowlist so that the uefisecapp client can register its
efivars backend on the DragonStation 6 and other carriers.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..862db6779093 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2273,6 +2273,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
 	{ .compatible = "radxa,dragon-q6a" },
+	{ .compatible = "radxa,rcore-q8280" },
 	{ .compatible = "samsung,galaxy-book4-edge" },
 	{ }
 };

-- 
2.56.1

