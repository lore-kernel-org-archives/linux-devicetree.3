Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018312;
	b=bGhh5+bb8kyUPtRYVr5FDbsUpWsBGzclY2F0uXqHMzb0xERRiUdBCwPvX63lZu72+m2A
	 bE5vR90Wr0/z9owk0qUHkopDOV8aTLPWhQDPwT7HI53AtacPLmBJchqsDLhd8XLangOWM
	 CQRc2ITACVO2fHSm1e89SVYZWuwNwVuQ8hsMH91gP7RPQ7YWlrKYSBX5fMoSOKnbqefXy
	 Mn4NkqoAhm/mEoCpkmHdVzhfrEswNQvESWXASIIRP4X2wzK8IN+j0j6VwIfRJfYQfZm33
	 2osAF+yAQ00Z4Exkxzfml/VdFulsl0rUHpKZ7lh9MOpxlEyjcud/srMFwVJJisnJ6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
	b=lrYtuWf59UOYf33/uVBvq44mNYLIay5FYJT1z4C3pSeSxlmT46Eowc51zKIC6fVVDhHL
	 q9sIzj0fIfKCpWIIehp+fIeKogATuwIlpEG9ETe2hqLKaF6ndZDIKI+i2WlbRTOdGdZHm
	 unlrhLpKm/jtdcdl0tbL9iuhCbxNlmAV8QGlS7v4htF+SVWAlC+EQb1QK/ylBNa9yR+8P
	 YuScqruIrEHs/8/g4u//xykZCMypUKPoEx2I7qVRTYPtasuuQDS8QQlJoKPrJI2RowNPA
	 BI8cGikmGzXloNkwE/xaQgSU0jzgriOFPZcW6Id02CooaIUWZ7pvvJc2s3wDlBJNyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D225F606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D225F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so13291075e9.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018310; x=1798623110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=iSOWY2gQFB7jxs630Y5qydRSW8rljXAz+m8bVYJPZXXixzm6hYKBFIXonumFdeh36u
         eejs/VhMuPtKd0p9HmreWy4awvRQUgecHMmRttXkwKQA6BZyGW/ERgoZWoRDrunXqDqN
         VRGXxqSqDboddcohzZuc2mRFVqIpo8kwa1OTQGgm5kmgXH/xJgF/aCi/RHHj959E7wBG
         wive01R6Ddt46igR2D6gORyHSrcokXcRkmWSCpZAhdOEZHMB+VUPBCc+IhPISzrT9t+F
         0oee7bB/bkE2n8bP55N8uXz4YaBj5aY3ChIY10yptPDkEolkFOA+v2HywUPTmCARjSsU
         VWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018310; x=1798623110;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=Pa59LDICiB8B9ft4i6z8evf8sONvWAawgQt9OlOQWlmtVGFDrDozjKRkQvPoByZOPS
         MBebb3RSN9qoLToRatpAqdPUJlyJvVTPS/DbJSgYfVNKPvchO6Lyayqy9FqesiSEkc5o
         pKvNni3uLqDEPsEl3L8vX43QGiIRxBPOCUiibSwOTiIA0Cgk5uQBWcCRv65usVJbBABt
         2Z6xAxY/v1GhSm0KDjOOdE8C/07xhFme68Tx93kTA2EIP4CydtQRF46Zx5oNHG7mFdhW
         iSZdDW0TcjlZ4BMD42PI0UspkEEZgSQPyAxWiHx0tMUO6vtoQjzz8bN0e/vNIJgXP31R
         4O/A==
X-Forwarded-Encrypted: i=1; AL+hErFC5GPRIluSPB8IHuAxZq+6W6VVQ9/f5+e9fjLBD890nHtTDL8kZKVLIJGErMtihJgkXy11iD9BfmA5@vger.kernel.org
X-Gm-Message-State: AB4q+uH9KOaVR5kycvtTnY2vtG7HaxiUJDLxJRK1SfEvPfPMWbNGFm4y
	2VNxlq8brin3f8BSkQ26XeTBbv/omEHuOh4gP8IVYr6USvr/oudX+n+C
X-Gm-Gg: AZFdTZfNaoVxxm/suXLxULFMQGzrxjQnlc7O5l9DbapHJ1tv+ISWDV/Nw1MZcKayk2O
	HIful6M/IaWdKuWKbxzOcCdpdcHh1aGzPj/KH2oLZ1LmXvxaq/9bXeRaFFSqQ3s53F6iFJeuc2C
	olyfFaFakOUSScAGV/kUecp/KLTFyrzwONP9zWMVeC2kcuNs98Y2Ks7ZFwX7mUp7pf1aU5pKG2t
	8V1OP2PDj8QWOlw/N752eRqm1017Bx20Tj+VAUN28gdY6ijh1yRf7hXTap5AOe45sLgcxLrrmcz
	UDGLiHIAze3OLDaCysWPQIblW4lPDzyajBJzlHtPZHoIaQ8qWAfrBtt2h4IJ2SmI4KiJDBtWPfJ
	JIjlvAbEVVCNXZcUYFkxMnocQJ1J/Eb4SRZsT4nrLnfyp5FSmB8cx//sgvqZQ2Azt0QFtZBBFNi
	XrFfJZjUpYG1Af/XDdc+cZACExiOR8/Ju3+RRY3kXp95uxY/Aqd4jfOqCLtegpjlPzOUx/3Ij03
	bYzYogxVks+n/eK715EMG3pZthE8l6C54jpvYV9WrMrM4Xo+Aj5OeHGgmHDfJLI/QWtyoHPgkIL
	ec7+pkRp+HzskMrqskOqWwyjeBmBEfGvGWIe9clwNzmtgOgfrUBHwFqQaylObgjKnqhTjxDiqPk
	6x4KgsU6dRbkvyPTKJMo3nptTT1fpSa7bnFDzpmihw0wkkbJ3jYS/y7CFVduYtCMi6jMw1NIRg8
	c9CWqurygGXvseebdn10JmaprdUXU6B++gtAdnEKYi12HgapjMjPwd2LuusXtivWqxYMtYTT0N2
	X3KqZCBB6Cg7Yl3NZg=
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdcf8be5cemr88322505e9.10.1798018309940;
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.17491054554636592651@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] Add OPLUS OTG VBUS quirk support
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on linux-next next-20261221.

Changes in v5:
 - Address the sashiko-bot review of v4:
   - Handle NOTIF_OTG_ENABLE/DISABLE only on the OPLUS-compatible quirk;
     other firmware keeps the unknown-notification log.
   - Serialize the OPLUS setup: enable_worker holds battmgr->lock across
     the notification request, USB_OTG_AP_ENABLE and the initial VBUS
     replay, and otg_worker waits for a setup-done flag.
   - In otg_worker, recheck service_up and read otg_enable under
     battmgr->lock. Bail out of setup if requesting notifications or
     enabling the AP fails.
   - Track a pending-notification flag, clear cached OTG state when the
     service goes down, and replay VBUS only after an actual notification
     from the current service session.
   - Disable OTG VBUS and AP enable in release_client().

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - Patch 2/2 applies (0001+0002) and compiles against next-20261221
   (qcom_battmgr.o, clang 23.1.5); checkpatch reports 0 errors and
   0 warnings for both patches.
 - The quirk itself was previously validated on a OnePlus 11 (SM8550,
   salami) running mainline 7.3.0-rc5: with an OTG adapter and a USB mass
   storage device attached, the port switched to host mode and xHCI
   enumerated 058f:6387 (usb-storage, sdg); unplugging it returned the
   gadget side.
 - The locking, state tracking and teardown changes added in v5 have not
   been tested on hardware; only compile and checkpatch were run on them.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |   1 +
 drivers/power/supply/qcom_battmgr.c           | 120 +++++++++++++++++-
 2 files changed, 117 insertions(+), 4 deletions(-)

-- 
2.56.1


