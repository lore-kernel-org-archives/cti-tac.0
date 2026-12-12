Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797109907;
	b=E22JtJ/JX7Z/aJ467DUkx1BDl4IzY7NO7RKfEcHQCOTHa3bvZ0KRdLApbuIsWKQxQTQi
	 zqmGSDmA0e6i3PhEfFbzFDKTyp+1pZfZLxaujLf84JysGMCTzMJmJffNI+RhWDQFx1pAp
	 ybgVSbvRMRFAGZUrScYXRFaYUJa/mmE6xuPQna/3gI5KTDOhGK4xnapeYxLFj6BSxkefd
	 ExbtFVBJySm7x178ZnVKxYyP6Grvi/mwl2SZXTXNjQGU2ONKXloSTe4gGIZxBxrFCDNP3
	 BCwlN0pfqfLe3VlPBUhjLOHwrkH03PZgqbOENtk6yVD4AzunW7XE4fRoiiGoJXgBKsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109907;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=OKWuO/jBaZaVbAZ6jkvEo6z+zOIcW01gUgZU7b9ia+o=;
	b=aztQgjT+eCOsGvPoLAYD+gWlFBUGQxvWdJq3PYcg9JEEeC6hS+tbE0g2S8hx/6ASgtbO
	 u0zAyT/FvShSKRpmpYKHELZgg0nfGa9J68vm+OmojdD2y9kGvZRvRDBVoQwI5HbfR1lui
	 S835nZadTkmtYA9oreKxfIymLue6lPj1wzVNOhD7UmZM/1xBvvvXpWftGIhkm88UqGK4u
	 IFXUStFfhB9jHtdcHQMraEhbPtE69KqYDVeLlFEu0l4sjvzu2hugsaNDqSpXBzJThgwod
	 ov1XxuUSsqRjdpYXcu9p+7wg5ktSebBM1R+9CfuNNP268CI2iddoPME2JzYC8TJDMpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eN6IIrOt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED38606A31A
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 21:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eN6IIrOt
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id C0B084008D
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 21:11:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -3.149
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xS6RFB5nvv-u for <cti-tac@lists.linuxfoundation.org>;
 Sat, 12 Dec 2026 21:11:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 92E4340049
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797109906;
	b=jg+Ht90LzDMmZFu9ADmSq+ACeyc9qyuA0KFm5A+YdTQYUH+dwV/NL/s5p/OPj+UQZx0d
	 wHVHrUtsMTK5F6DqQghvpzIvlowMsE+F/OmTDauJbW6AX7/xbtQXuWyqsvopvhI3aahMp
	 DP+IbUvRdRwzWTiwGETopfwBTNJKFHQ7JePvukBGDQoDeH+OFVF+AdxFCH69R5OsXrJAC
	 gDyeBrQL0f8XziSOQ8LcLnH3kdeKcYnw9woBy1kNLRiy4C5i/wk/vocAr1HETtBEyVr94
	 DHNaMBFWt6+FiboC49sFdch+/U3/HMblXgUEuKzkxj4JN9NWKuiyyrQAweDVWLufpTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797109906;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=OKWuO/jBaZaVbAZ6jkvEo6z+zOIcW01gUgZU7b9ia+o=;
	b=oLzwtwBIVYoju65CbuQd/yYoFnF4UjpP3uUcPdUzzXGprAyRXijF2yBNpB646fCOyGy2
	 DQH9ePhyJsfthof4mgyZCmVtkW0jQPPcwEMqLHC6Kd9QYvWvrOexGslbbCEWdLjFLDsk9
	 SK/RLLth9v4dWDHymvgrY+jxFtxvgfqaVNjsGdsYb8qqlPpnmwEPZxgohkg5KxkKXOsKR
	 iqz0gUGlY7AwMWosCfGONWCyDpq6ebVmKaeRy3J0IOStU2wL1PPREAYLh9EUG0dY99oQg
	 vxuYqmEb3PdTk6j3E++BgVTgiqQvqF40BE9D4EQX8VUZjzErPMKyCedWdMLQ+d2+aCQ==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eN6IIrOt;
	arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=carlos@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eN6IIrOt
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by smtp2.osuosl.org (Postfix) with ESMTPS id 92E4340049
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 21:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797109903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OKWuO/jBaZaVbAZ6jkvEo6z+zOIcW01gUgZU7b9ia+o=;
	b=eN6IIrOtanexh2Gja8v0E5NircZw3ktMBF7Ad7atATgTroMWIf4LW8pvR2MKZQWaNPcLEL
	ZAnD7k0CNlb1GQw6yOuj0OnumWmEkeT1r7i0bEJaDOG0Kzmv/V0cIzWCxN7v0p6nsIPym8
	BlYT9+yKgNjLCvBHiuUP6KztkURkZtQ=
X-MC-Rep: binary re single
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-151-0awkL_ODOumApKFFqBWYTg-1; Sat, 12 Dec 2026 21:11:41 +0000
X-MC-Unique: 0awkL_ODOumApKFFqBWYTg-1
X-Mimecast-MFC-AGG-ID: 0awkL_ODOumApKFFqBWYTg_1797109901
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so474851285a.2
        for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 13:11:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109901; x=1797714701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKWuO/jBaZaVbAZ6jkvEo6z+zOIcW01gUgZU7b9ia+o=;
        b=gKX4yu1lFn3x/H32Q5u10maOpBtX76OwF0C5DppD73F6mJ21sqyqvO1Cd6zpiYpdQV
         inJxyuk1h9odEn7H89XumlSJ5V+gy4ZvCm6Hph26Yk82yC0LrxNPur1CssBCJNPI8RYX
         RJtON2FnQOXxAc5HqNvLRjxwdshTYlSZWGE1h7sRNH4UaBC8SzDfSYXzhFQPZ1FZvfDL
         tJXXHIDLfkxH9MuEV8/zAYOhSZcxZbWAKzbyKebMv4fx+NxyG0z2DpElOKTZthFUp+Uu
         qyzv38KxiJF82I5e+HBmIu5JzYHxQ0AOZKASlK8jpRAov7UneBkdMFiEKWlExCfVIZTt
         Ho3g==
X-Gm-Message-State: APuU4Z8MWROFXg7iUi01PVNoBtNbmYfu4GACWYD9J4vrbFz3hutt+A3N
	f81arlbqpLcUxJfYaihC6LcseVpWa8fzb+ZJhaP4vMCADj1ZsgkRK16CKsvdz5PquMIJ2Ip0LK5
	MDtgq3KwqH/dFRFoxQzUv6+XfU5YJ2Tz4Gp9UVhHdwPAMIyCNhOg1kEUDolIsy8NrdPcJawa+Fy
	V6OcUGOaEQZwO3fQCSUerAHySU2cKb8SuAMeu1WaIQa42RAdcRfJLLxg==
X-Gm-Gg: AZFdTZftIyWsvVBkMZau934J+VKeVtJmu2euJHvRy5B0qy+wYh8Efb4Gq78EldyU1Ff
	WqU2mm6BRBRxec4VZZ8QJt05x9hVurQzgJfJcElehysF1X5IsLwEmVRbsjGpMk82H5ttAGALEWC
	hPHyc13ty2AVW/cO3SrpaBXcj3n8XmF3ocVOtcEOJGCDa2IrKCtcTiuNduTbCY3KrCrujswFSnR
	xpnrSIcGaraep1u4jGXbYzE6RJIsduHFiNlnhR3n4ZMOacS31b6U0Ms0w/0xfcxcB/usYJUtMSQ
	WI5cjgZx/EA0gsrrzY3sZ1AjcBNbej5NIs9u+ooIpQKV5mzCS8FhGm+ej2lJR/b+r5hAByHr06A
	qBLefXKNwC58J5gT0XaWQgZouULvQizrcn7SFL5NNrwpZpp4ns3WTn4CUFgv+luVXRBbBW7wbOY
	rwbIXN3LfEjy0Nu5O3Zy2AA3VcyB3mOtMyOWd77dwNNH0ZQd6RllAlunO0cVLB1qBqRDW84pCYp
	Yk+Ug==
X-Received: by 2002:a05:620a:3187:b0:93e:c12c:f136 with SMTP id af79cd13be357-94b003d448fmr363540385a.81.1797109900957;
        Sat, 12 Dec 2026 13:11:40 -0800 (PST)
X-Received: by 2002:a05:620a:3187:b0:93e:c12c:f136 with SMTP id af79cd13be357-94b003d448fmr363536185a.81.1797109900367;
        Sat, 12 Dec 2026 13:11:40 -0800 (PST)
Received: from codonell-thinkpadp16vgen1.rmtcaon.csb ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b78dc5eb6sm24619385a.33.2026.12.12.13.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:11:39 -0800 (PST)
From: Carlos O'Donell <carlos@redhat.com>
To: cti-tac@lists.linuxfoundation.org
Cc: Carlos O'Donell <carlos@redhat.com>
Subject: [PATCH v2 1/1] Add second public key for Carlos O'Donell
Date: Sat, 12 Dec 2026 16:11:08 -0500
Message-ID: <20261212211134.217588-2-carlos@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212211134.217588-1-carlos@redhat.com>
References: <20261212211134.217588-1-carlos@redhat.com>
X-Mailing-List: cti-tac@lists.linuxfoundation.org
List-Id: <cti-tac.lists.linuxfoundation.org>
List-Post: <mailto:cti-tac@lists.linuxfoundation.org>
List-Help: <mailto:cti-tac+help@lists.linuxfoundation.org>
List-Subscribe: <mailto:cti-tac+subscribe@lists.linuxfoundation.org>
List-Unsubscribe: <mailto:cti-tac+unsubscribe@lists.linuxfoundation.org>
List-Owner: <mailto:cti-tac+owner@lists.linuxfoundation.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YA_St_FCOlihzXlUcXUW1SolwjK4u6uq93kV39hSvKE_1797109901
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: quoted-printable
content-type: text/plain; charset="US-ASCII"; x-default=true

Second public key stored on hardware security key.
Signed with the first key.

Signed-off-by: Carlos O'Donell <carlos@redhat.com>
---
Changes in v2:
- Fixed cut-and-paste error adding key format.

 allowed-signers | 1 +
 1 file changed, 1 insertion(+)

diff --git a/allowed-signers b/allowed-signers
index 14647cd..39193c3 100644
--- a/allowed-signers
+++ b/allowed-signers
@@ -2,4 +2,5 @@ konstantin@linuxfoundation.org namespaces=3D"git" ssh-rsa A=
AAAB3NzaC1yc2EAAAADAQAB
 siddhesh@gotplt.org namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAA=
EAQC+G9IIstq0RqX9FijCU3w+CUuY/FU60sqUUd3kUVq2cm8iQBSCkphlMww5PYeTvZu5hPo0zx=
Mlt5E26X27cmosmpKDd77ZKYm+4H9hVX7zfjgOh/2cw1FpfKTa82P6NMma0YN0BR7CE5pUhhIJN=
0/hjTifLcT/6BBih6dcLT1GCXgfulspMuQVjurlemWJsyswgpXJfLmaN5VR69OxpW93KbHtGkYS=
rGQjADmJmirAsfmaAAm2SgcQt191rIouFF7hrEI9Y1xD2AO/fSxyoqG6s3P3uQ0/bHx7TlEJkHv=
CvqqibtvP5U5V6V9LzJNVyYVv9w6zwmhDES7mMGGGxUhgwqjnJAjB0LeuDXcJNCYSdOIqy4F1fI=
t9fXSMGB2FAFbAtuuIF2Sg55I16ti+yLYfJ3yKH5MS9bTlrl9Lc910VUjRr4pOJAT28WOet7h7z=
HQGmVAJKALQP1e6Z/X1b8VueC83Z/BeKbxuLXgpKMvo6JWz3vB9dilWfAWJUrnabMmMJhRBjtH0=
NBEzEW0HdcKRFN8nLI9GtIHhEkkheR37Nm9fWV4Nj5MqgldenxeAipOLN8A2ulddFGQ3cy4RhjL=
ybt1YNRSjZXnQnUXMvhntMe9YXxeVzSpAUsCeQ5L6T0KJ3A4kfb4oX2lR6X5n2k2LQYWjYArzA7=
VsWLuoFb0cAqsj/jec/adJodXIXI5IYySIJOTfW6s2aXJYJdjG30WNWclBE6O4gUCOT4DkYNAur=
1YZ/L1IhSWKP/d7HHk83DZkAjz3oEnEf+G5gcQnSpwLrLTIu3atMwX6EHb2VKHcHpufJ+x+inGK=
Q7XTkXXxZ7iHiqlcSTwXApRl2UqcZarABvgjeyDlzRTTfiCdunaKEWPpj+BusLhyEjhhOqTer5v=
Gkp2Eu+F45qEA6hxQB5CvpEtkdRNhV8UoFNchDGWMlhdN3V01hi82CfeX/Xb6rQPsrGXM5F/p+z=
46syhrQ9cZszftD8MjrVD6zPNIm21JeKsqev1BzNPJ0QCSLrzfdEspowTK2rr/e1Ig3SxtJhWwB=
uiY+SnATfJDeuJ5N+HLDHVgI+SgK1aAOk31GVPvJk1KcWm9ELyHafC2qTaq7cTHOpuGOOKnWhoS=
SreAbUmiGU+U6a6gJlAQqffdlvzFlKKb6NdpiTkITSKCG0B+j1oPYsGs1Vk4T/xs0IAhiEs3qh8=
CpvV7dTzK4HfBL2zDREiPAAIt/1v49BPtPggivFeuZnpx5HUt07z2CQgPWtYna2jlIHkfikpV+o=
6JqFWM10jz/Px7ASxUby11NwkMo8tT1jl8R5TEOVfV8MLdUk/vjKOsc/dKIoMXwBB4tPj6VEoOe=
SiZSiIqUfX/VsV2SHJR siddhesh@gotplt.org
 josmyers@redhat.com namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAABIwAAAgE=
AqMVeupeIp+DfCS23ae2NJTOAY9jaDWRBuNBcbsgwdzcHBvkS9PRkSm5AuYL04eL/iKmY3wQDC0=
8f8qhtUqJcOxbfKT+wQOuMbLFnMFkjQ6N+u6OZNco5ruMUfDAMOJPSObomq9P8+pW0RBKtDDvaf=
jObc6HNY7uezOxXMy7UU+UHLdL2nkFO/iT3gVVWwhsCw086lUmHfiKQy1D7M+ZndjmEqer6olk6=
HJQReA+2w78x6TInDYXTHeO6weyEXeiMmp9gAo0GdEXWplLJ7ULgWFlGGLfSLPZPapgZfL8B/A/=
BnhHLs2QL0/3pqacXlI52x8v8BUVpofRR4cr6PKQmO79oHZwr8HACf/OTf8xktodDh+QEYizwlW=
mW98nbBMPn4k5xPPx+tnB4+LBTreq1dFuKPJ8DEx3/73mDqVqMsi/SDrhjLqjGZfTgKmLG2qQrl=
L/EnEPyWayxsRINZEdERciMFkauvDlJoRfz6BwnFhsWubw4W7Fypx5H0f9AEn9PPSoNnh3fRapi=
NK46sdQerLlzW+/CJvVD/2LRTY1hTdjvosgWAJk2KT//WOWDHr+pchdGLdtGsX1rnyxDyuWjvyg=
5SLWIAC9NXWbrKJql+KMxGh7JISgexVY4kf41fatyxaCVyQN+HFd3W6CZiRo11uZWe0y2BTVR+X=
bS6y9YDZs=3D jsm28@cam.ac.uk
 carlos@redhat.com namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACA=
QDguD5FgdHyyGZptMSAD2UykVWBJo1h1v7mPabJTWDY2fVtlyFG5cuURQ9t80ktenWZOzj0tqWe=
ihoBiC+zfJ5geR3rOLciPMI0YnAFTXeownHHGmP3q3I0YorXYacnFhtShHNCpYDpu8ScFiTowqQ=
rh2d/2C6N+42OyYDDJrB2Znv8uiORmHR2cYLpYaR3G3B//Nuc7qFO7miK9PAOT44AfoGlZBDEAZ=
LYRaLSNCjfsptekxPd3EEpBv1p+iEt70qK+UMemtMfVa9CnAv7U2eQM6JerseBd/Nt3fO5thCzy=
gga8WKMvqphIPr8shWAJmOmy7BQwZha8u590BI4ECqAlG9qBqdLyglyQcOOj6AOjGhvB3IQjiuj=
j8PsrvF9Opy1cZSPsGocoyNJ+9EWFe5WszwK7B232Ul0OLbQJkG5UYqNecmRauSrqmlMxfq4KIl=
f+g3tkWjFrrigPzGcr2KF3zOrENUV919c2JXhfwMor0AvDbZv7MK8ZfWIlJIMB+dpy8eYYK4yUw=
ZffOo6FseduMdIqsTrfo2lx+iEeSXmCcbs91Gti0xpy2hqkNvO6h+b2aPCGdq6daA7ZqzMxpvGs=
x9HKe6mDPFxlT9pwzM0Hd5f2/Q/1triAnVUxEthLLPv7yxF/tkT+Fx9T619P0V/K/nBXzc4BDAs=
hETdl+MDIQ=3D=3D carlos@athas
+carlos@redhat.com namespaces=3D"git" sk-ssh-ed25519@openssh.com AAAAGnNrLX=
NzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDZzdsWqmGyUI6QmjbuvCJGE6wt0MxWWuG2I2CEtv=
3xfAAAABHNzaDo=3D Nitrokey Upstream
 dje.gcc@gmail.com namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACA=
QD5GbQEkCsI251G3QC790jlTD3/BzHjMTNK/hvsibIUl9/xhXz00LaXsV3Cjcf/xZW6UX9vd4J5=
TmTNoBxc+sODqHTt8RS9qPJbdQbRn1+L5rjTigsdZpvlImVhC3E7moXoLe4evDIxWy8rMIms0DN=
SGGJMp5qt9noaplXro+zuUBXS71xbEmyrVlNdeImZEyadWg1xPoHZrCIiGOQaFMVigbxGrhuUsY=
SC/6Y6nKbXnGCS795K4w3vLQWOsPGkmeALfyrgTwTW6goa0uIJORLznWWPJgqJs5LBOgP0WQ8Fx=
kyglrC0cEiLD7QC2UXrqP6ygyA4yMHLJN463XGrB0A2WM+Q2btUKgs8ItNeqX2Pp4fFv4xXwqQ9=
IIS03zTFaoYKt+9o97mrZTLuzM4jUhPDDjmGeSJMbgseeuBE1Soh64n9DprufYxSSeuNTtRYmrn=
eV+fuuh/X5gAKlkxbejoOvjSCdm123f9bOSBckYqvuwzAeX0BFRnq4KitjYk7pbnk0DumQ2L8FM=
KhPIWUt2Wfait7E3sMMc+PsS1w7Oow2ydnfo8kA1bb2AKCxbApzaX6RcBecho3EmhfDFBkZb89d=
OYRwuVq48ER6xlkvy9A7QI9iGcwA5nGrNSRPpQZTegoxu4qHgval2DDUxT0/8dbqaJb3rP3VpTA=
92V9Q3bWMQ=3D=3D dje.gcc@gmail.com
--=20
2.56.1


